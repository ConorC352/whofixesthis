class ProblemCategory < ApplicationRecord
  has_many :agency_category_mappings, dependent: :destroy
  has_many :agencies, through: :agency_category_mappings

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true

  def national_only?
    agencies.any? && agencies.all?(&:national?)
  end
end
