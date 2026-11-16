class AgencyCategoryMapping < ApplicationRecord
  belongs_to :agency
  belongs_to :problem_category

  validates :agency_id, presence: true
  validates :problem_category_id, presence: true
  validates :agency_id, uniqueness: { scope: :problem_category_id, message: "can only map once per category" }
end
