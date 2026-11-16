require "test_helper"

class Admin::CouncilsControllerTest < ActionDispatch::IntegrationTest
  setup do
    post admin_login_path, params: { password: "admin123" }
  end

  test "index lists all councils" do
    get admin_councils_path
    assert_response :success
    assert_select "h1", text: /Councils/
  end

  test "new renders form" do
    get new_admin_council_path
    assert_response :success
    assert_select "form"
  end

  test "create with valid params adds council" do
    assert_difference "Council.count", 1 do
      post admin_councils_path, params: {
        council: { name: "Limerick City Council", county: "Limerick", website: "https://www.limerick.ie" }
      }
    end
    assert_redirected_to admin_councils_path
  end

  test "create with missing name re-renders form" do
    assert_no_difference "Council.count" do
      post admin_councils_path, params: {
        council: { name: "", county: "Limerick", website: "https://www.limerick.ie" }
      }
    end
    assert_response :unprocessable_entity
  end

  test "edit renders pre-filled form" do
    council = councils(:dublin_city)
    get edit_admin_council_path(council)
    assert_response :success
    assert_select "input[value=?]", council.name
  end

  test "update with valid params saves changes" do
    council = councils(:cork_city)
    patch admin_council_path(council), params: {
      council: { name: "Updated Cork Council", county: council.county, website: council.website }
    }
    assert_redirected_to admin_councils_path
    assert_equal "Updated Cork Council", council.reload.name
  end

  test "destroy removes council" do
    council = Council.create!(name: "Temp Council", county: "Tipperary", website: "https://temp.ie")
    assert_difference "Council.count", -1 do
      delete admin_council_path(council)
    end
    assert_redirected_to admin_councils_path
  end
end
