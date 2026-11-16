require "test_helper"

class ProblemsControllerTest < ActionDispatch::IntegrationTest
  test "homepage loads successfully" do
    get root_path
    assert_response :success
    assert_select "h1", text: /Who Fixes This/i
  end

  test "homepage shows all categories" do
    get root_path
    assert_response :success
    assert_select "a", text: /Pothole/
    assert_select "a", text: /Drainage/
  end

  test "selecting a category shows matching agencies" do
    category = problem_categories(:potholes)
    get root_path, params: { category_id: category.id }
    assert_response :success
    assert_select "h3", text: /Dublin City Council Roads/
  end

  test "selecting a category shows eircode input" do
    category = problem_categories(:potholes)
    get root_path, params: { category_id: category.id }
    assert_response :success
    assert_select "input[name=eircode]"
  end

  test "eircode filters agencies to matching council" do
    category = problem_categories(:potholes)
    get root_path, params: { category_id: category.id, eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /Dublin City Council/
  end

  test "unknown eircode shows unmatched warning" do
    category = problem_categories(:potholes)
    get root_path, params: { category_id: category.id, eircode: "ZZZ 9999" }
    assert_response :success
    assert_select "p", text: /Couldn't match/
  end

  test "selecting a category with no agencies shows message" do
    empty_category = ProblemCategory.create!(name: "Empty Category", description: "No agencies yet")
    get root_path, params: { category_id: empty_category.id }
    assert_response :success
    assert_select "p", text: /No agencies found/
  end

  test "invalid category_id returns empty results gracefully" do
    get root_path, params: { category_id: 99999 }
    assert_response :success
  end
end
