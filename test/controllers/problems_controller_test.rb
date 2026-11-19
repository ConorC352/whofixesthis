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
    assert_select "p", text: /Select a problem category/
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
    get problem_path(category), params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "h2", text: /Dublin City Council Roads/
  end

  test "selecting a category with no agencies shows message" do
    empty_category = ProblemCategory.create!(name: "Empty Category", description: "No agencies yet")
    get problem_path(empty_category), params: { eircode: "D01 X2Y3" }
    assert_response :success
    assert_select "p", text: /No agencies found/
  end

  test "only national agencies are shown when no local agencies exist for the council" do
    category = problem_categories(:potholes)
    national = Agency.create!(
      name: "National Pothole Agency",
      description: "Handles potholes nationally",
      phone: "1800 000 000",
      national: true
    )
    category.agencies << national

    get problem_path(category), params: { eircode: "T12 X2Y3" }

    assert_response :success
    assert_select "p", text: /No local agencies found/
    assert_select "h2", text: /National Pothole Agency/
    assert_select "h2", text: /Dublin City Council Roads/, count: 0
  end

  test "no agencies are shown when neither local nor national agencies exist for the council" do
    category = problem_categories(:potholes)

    get problem_path(category), params: { eircode: "T12 X2Y3" }

    assert_response :success
    assert_select "h2", text: /Dublin City Council Roads/, count: 0
    assert_select "p", text: /No agencies found/
  end
end
