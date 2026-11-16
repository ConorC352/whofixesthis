require "test_helper"

class ProblemsControllerTest < ActionDispatch::IntegrationTest
  test "homepage loads successfully" do
    get root_path
    assert_response :success
    assert_select "h1", text: /Who Fixes This/i
  end

  test "homepage shows eircode input before categories" do
    get root_path
    assert_response :success
    assert_select "input[name=eircode]"
    assert_select "a", text: /Pothole/, count: 0
  end

  test "entering eircode reveals category list" do
    get root_path, params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "h2", text: /What.*problem/i
    assert_select "a", text: /Pothole/
  end

  test "valid eircode shows matched council confirmation" do
    get root_path, params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /Dublin/
  end

  test "unknown eircode still shows categories with warning" do
    get root_path, params: { eircode: "ZZZ 9999" }
    assert_response :success
    assert_select "p", text: /Couldn't match/
    assert_select "a", text: /Pothole/
  end

  test "selecting a category with valid eircode shows local agencies" do
    category = problem_categories(:potholes)
    get root_path, params: { eircode: "D01 X2Y3", category_id: category.id }
    assert_response :success
    assert_select "h3", text: /Dublin City Council Roads/
  end

  test "selecting a category with no agencies shows message" do
    empty_category = ProblemCategory.create!(name: "Empty Category", description: "No agencies yet")
    get root_path, params: { eircode: "D01 X2Y3", category_id: empty_category.id }
    assert_response :success
    assert_select "p", text: /No agencies found/
  end
end
