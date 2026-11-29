class Lookup < ApplicationRecord
  NATIONAL_COUNTY = "National"

  belongs_to :problem_category

  validates :county, presence: true

  scope :recent, -> { where(created_at: 30.days.ago..) }
  scope :this_year, -> { where(created_at: Time.current.beginning_of_year..) }

  def self.top_categories_for(county, limit: 3)
    where(county: county)
      .group(:problem_category_id)
      .order("count_all DESC")
      .limit(limit)
      .count
  end

  def self.national_top(limit: 6)
    group(:problem_category_id)
      .order("count_all DESC")
      .limit(limit)
      .count
  end

  def self.county_totals
    group(:county)
      .order("count_all DESC")
      .count
  end
end
