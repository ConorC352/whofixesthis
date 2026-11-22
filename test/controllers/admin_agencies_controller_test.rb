require "test_helper"

class Admin::AgenciesControllerTest < ActionDispatch::IntegrationTest
  setup do
    post admin_login_path, params: { password: "admin123" }
  end

  test "index lists all agencies" do
    get admin_agencies_path
    assert_response :success
    assert_select "h1", text: /Agencies/
  end

  test "new renders form" do
    get new_admin_agency_path
    assert_response :success
    assert_select "form"
  end

  test "create with valid params adds agency" do
    assert_difference "Agency.count", 1 do
      post admin_agencies_path, params: {
        agency: {
          name: "New Test Agency",
          description: "A test agency description",
          phone: "01 555 5555",
          council_id: councils(:dublin_city).id
        }
      }
    end
    assert_redirected_to admin_agencies_path
  end

  test "create with missing name re-renders form" do
    assert_no_difference "Agency.count" do
      post admin_agencies_path, params: {
        agency: { name: "", description: "desc", phone: "01 555 5555", council_id: councils(:dublin_city).id }
      }
    end
    assert_response :unprocessable_entity
  end

  test "edit renders pre-filled form" do
    agency = agencies(:dublin_roads)
    get edit_admin_agency_path(agency)
    assert_response :success
    assert_select "input[value=?]", agency.name
  end

  test "update with valid params saves changes" do
    agency = agencies(:dublin_roads)
    patch admin_agency_path(agency), params: {
      agency: { name: "Updated Agency Name", description: agency.description, phone: agency.phone, council_id: agency.council_id }
    }
    assert_redirected_to admin_agencies_path
    assert_equal "Updated Agency Name", agency.reload.name
  end

  test "update saves Bluesky URL" do
    agency = agencies(:dublin_roads)
    bluesky_url = "https://bsky.app/profile/newagency.bsky.social"
    patch admin_agency_path(agency), params: {
      agency: { name: agency.name, description: agency.description, phone: agency.phone, council_id: agency.council_id, bluesky_url: bluesky_url }
    }
    assert_redirected_to admin_agencies_path
    assert_equal bluesky_url, agency.reload.bluesky_url
  end

  test "destroy removes agency" do
    agency = agencies(:cork_roads)
    assert_difference "Agency.count", -1 do
      delete admin_agency_path(agency)
    end
    assert_redirected_to admin_agencies_path
  end
end
