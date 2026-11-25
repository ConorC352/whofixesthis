require "test_helper"

class Admin::AgenciesControllerTest < ActionDispatch::IntegrationTest
  test "index can filter to agencies needing verification" do
    admin_login
    agencies(:dublin_roads).update!(last_verified_at: Time.current)

    get admin_agencies_path(needs_verification: 1)

    assert_response :success
    assert_select "td", text: agencies(:cork_roads).name
    assert_select "td", text: agencies(:dublin_roads).name, count: 0
  end

  test "index can filter to agencies with link issues" do
    admin_login
    agencies(:dublin_roads).update_columns(link_status: "broken", link_error: "HTTP 404")

    get admin_agencies_path(link_issue: 1)

    assert_response :success
    assert_select "td", text: agencies(:dublin_roads).name
    assert_select "td", text: agencies(:cork_roads).name, count: 0
  end
end
