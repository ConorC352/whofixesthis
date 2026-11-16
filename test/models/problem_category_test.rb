require "test_helper"

class ProblemCategoryTest < ActiveSupport::TestCase
  test "valid with all required fields" do
    category = ProblemCategory.new(name: "Graffiti", description: "Graffiti and vandalism issues")
    assert category.valid?
  end

  test "invalid without name" do
    category = ProblemCategory.new(description: "Some description")
    assert_not category.valid?
    assert_includes category.errors[:name], "can't be blank"
  end

  test "invalid without description" do
    category = ProblemCategory.new(name: "Graffiti")
    assert_not category.valid?
    assert_includes category.errors[:description], "can't be blank"
  end

  test "name must be unique" do
    ProblemCategory.create!(name: "Unique Category", description: "A description")
    duplicate = ProblemCategory.new(name: "Unique Category", description: "Another description")
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end

  test "has many agencies through mappings" do
    category = problem_categories(:potholes)
    assert_respond_to category, :agencies
    assert_includes category.agencies, agencies(:dublin_roads)
  end
end
