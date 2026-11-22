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

  private

  def page_path_is_local
    return if page_path.blank?

    unless page_path.start_with?("/") && !page_path.start_with?("//")
      errors.add(:page_path, "must be a local path")
    end
  end

  def sync_reviewed_at
    self.reviewed_at = status == "pending" ? nil : (reviewed_at || Time.current)
  end
end
