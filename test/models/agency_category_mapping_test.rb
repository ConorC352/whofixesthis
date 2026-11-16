require "test_helper"

class AgencyCategoryMappingTest < ActiveSupport::TestCase
  test "valid with agency and category" do
    mapping = AgencyCategoryMapping.new(
      agency: agencies(:cork_roads),
      problem_category: problem_categories(:potholes)
    )
    assert mapping.valid?
  end

  test "prevents duplicate agency and category mapping" do
    duplicate = AgencyCategoryMapping.new(
      agency: agencies(:dublin_roads),
      problem_category: problem_categories(:potholes)
    )
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:agency_id], "can only map once per category"
  end

  test "invalid without agency" do
    mapping = AgencyCategoryMapping.new(problem_category: problem_categories(:potholes))
    assert_not mapping.valid?
  end

  test "invalid without problem category" do
    mapping = AgencyCategoryMapping.new(agency: agencies(:dublin_roads))
    assert_not mapping.valid?
  end
end
