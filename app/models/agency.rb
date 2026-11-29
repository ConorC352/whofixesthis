class Agency < ApplicationRecord
  VERIFICATION_STALE_AFTER = 6.months
  LINK_STATUSES_NEEDING_ATTENTION = %w[broken redirected error].freeze

  has_many :agency_category_mappings
  has_many :problem_categories, through: :agency_category_mappings
  has_many :contact_channels
  belongs_to :council, optional: true

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :phone, presence: true
  validate :council_or_national

  scope :national, -> { where(national: true) }
  scope :local,    -> { where(national: false) }
  scope :needs_verification, -> {
    where(last_verified_at: nil).or(where("last_verified_at < ?", VERIFICATION_STALE_AFTER.ago))
  }
  scope :links_needing_attention, -> {
    where(link_status: LINK_STATUSES_NEEDING_ATTENTION).where(link_ignored_at: nil)
  }

  def self.search(query)
    return all if query.blank?

    term = "%#{sanitize_sql_like(query.strip.downcase)}%"
    left_joins(:council, :problem_categories)
      .where(
        "LOWER(agencies.name) LIKE :term OR
         LOWER(agencies.description) LIKE :term OR
         LOWER(agencies.email) LIKE :term OR
         LOWER(agencies.website) LIKE :term OR
         LOWER(councils.name) LIKE :term OR
         LOWER(problem_categories.name) LIKE :term",
        term: term
      )
      .distinct
  end

  def verification_state
    return :unknown if last_verified_at.blank?

    last_verified_at < VERIFICATION_STALE_AFTER.ago ? :stale : :fresh
  end

  def needs_verification?
    verification_state != :fresh
  end

  def link_issue?
    LINK_STATUSES_NEEDING_ATTENTION.include?(link_status) && !link_ignored?
  end

  def link_ignored?
    link_ignored_at.present?
  end

  def link_label
    return "Link warning ignored" if link_ignored?
    return "Link check: #{link_status.humanize}" if link_status.present?

    "Link check not run"
  end

  def verification_label
    case verification_state
    when :fresh
      "Contact verified #{last_verified_at.strftime('%-d %B %Y')}"
    when :stale
      "Contact last verified #{last_verified_at.strftime('%-d %B %Y')} - needs checking"
    else
      "Contact verification date not recorded"
    end
  end

  private

  def council_or_national
    unless national? || council_id.present?
      errors.add(:base, "Agency must either be national or belong to a council")
    end
  end
end
