class ContactChannel < ApplicationRecord
  belongs_to :agency

  validates :contact_type, presence: true
  validates :value, presence: true
  validates :agency_id, presence: true
end
