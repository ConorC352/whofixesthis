class Agency < ApplicationRecord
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

  private

  def council_or_national
    unless national? || council_id.present?
      errors.add(:base, "Agency must either be national or belong to a council")
    end
  end
end
