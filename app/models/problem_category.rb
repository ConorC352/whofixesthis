class ProblemCategory < ApplicationRecord
  has_many :agency_category_mappings
  has_many :agencies, through: :agency_category_mappings

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end
