class Agency < ApplicationRecord
  has_many :agency_category_mappings
  has_many :problem_categories, through: :agency_category_mappings
  has_many :contact_channels
  belongs_to :council

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :phone, presence: true
  validates :council_id, presence: true
end
