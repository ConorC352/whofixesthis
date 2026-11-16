class Council < ApplicationRecord
  has_many :agencies

  validates :name, presence: true, uniqueness: true
  validates :county, presence: true
  validates :website, presence: true
end
