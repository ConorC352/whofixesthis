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

  test "admin can ignore and unignore a link warning" do
    admin_login
    agency = agencies(:dublin_roads)
    agency.update_columns(link_status: "broken", link_error: "HTTP 403")

    post toggle_link_ignore_admin_agency_path(agency)

    assert_redirected_to admin_agencies_path
    assert_not_nil agency.reload.link_ignored_at
    assert_not_includes Agency.links_needing_attention, agency

    post toggle_link_ignore_admin_agency_path(agency)

    assert_redirected_to admin_agencies_path
    assert_nil agency.reload.link_ignored_at
    assert_includes Agency.links_needing_attention, agency
  end
end
