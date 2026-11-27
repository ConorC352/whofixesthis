require "uri"

class ContactReport < ApplicationRecord
  REPORT_TYPES = %w[bad_contact suggest_agency].freeze
  STATUSES = %w[pending reviewed dismissed].freeze

  belongs_to :agency, optional: true
  belongs_to :problem_category, optional: true
  belongs_to :council, optional: true

  validates :report_type, inclusion: { in: REPORT_TYPES }
  validates :status, inclusion: { in: STATUSES }
  validates :message, presence: true, length: { maximum: 2000 }
  validates :subject, length: { maximum: 200 }
  validates :reply_email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :page_path, length: { maximum: 500 }
  validate :page_path_is_local

  before_validation :strip_page_path_params
  before_save :sync_reviewed_at

  attr_accessor :website, :started_at

  scope :pending, -> { where(status: "pending") }
  scope :recent, -> { order(created_at: :desc) }

  def spam?
    website.present? || instant_submission?
  end

  def instant_submission?
    return false if started_at.blank?

    elapsed = Time.current.to_i - started_at.to_i
    elapsed.negative? || elapsed < 2
  end

  def pending?
    status == "pending"
  end

  def reviewed?
    status != "pending"
  end

  def page_path=(value)
    @page_path_source = value
    write_attribute(:page_path, sanitized_page_path(value))
  end

  private

  def strip_page_path_params
    write_attribute(:page_path, sanitized_page_path(page_path))
  end

  def sanitized_page_path(value)
    return if value.blank?

    URI.parse(value).path
  rescue URI::InvalidURIError
    nil
  end

  def page_path_is_local
    source = @page_path_source.presence || page_path
    return if source.blank?

    unless source.start_with?("/") && !source.start_with?("//")
      errors.add(:page_path, "must be a local path")
    end
  end

  def sync_reviewed_at
    self.reviewed_at = status == "pending" ? nil : (reviewed_at || Time.current)
  end
end
