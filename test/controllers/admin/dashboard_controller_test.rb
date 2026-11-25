require "test_helper"

class Admin::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "dashboard surfaces agencies needing verification" do
    admin_login
    agencies(:dublin_roads).update!(last_verified_at: Time.current)

    get admin_root_path

    assert_response :success
    assert_select "h2", text: "Contacts needing verification"
    assert_select "a", text: agencies(:cork_roads).name
    assert_select "a", text: agencies(:dublin_roads).name, count: 0
  end

  test "dashboard surfaces agencies with link issues" do
    admin_login
    agencies(:dublin_roads).update_columns(link_status: "broken", link_error: "HTTP 404")

    get admin_root_path

    assert_response :success
    assert_select "h2", text: "Links needing attention"
    assert_select "a", text: agencies(:dublin_roads).name
  end
end
