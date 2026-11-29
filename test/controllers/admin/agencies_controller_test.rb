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

  test "index can search agencies by name email or council" do
    admin_login

    get admin_agencies_path(q: "dublincity")

    assert_response :success
    assert_select "td", text: agencies(:dublin_roads).name
    assert_select "td", text: agencies(:cork_roads).name, count: 0
    assert_select "input[name='q'][value='dublincity']", count: 1
  end

  test "search can be combined with existing filters" do
    admin_login
    agencies(:cork_roads).update!(last_verified_at: Time.current)

    get admin_agencies_path(q: "roads", needs_verification: 1)

    assert_response :success
    assert_select "td", text: agencies(:dublin_roads).name
    assert_select "td", text: agencies(:cork_roads).name, count: 0
    assert_select "input[name='needs_verification'][value='1']", count: 1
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

  test "agency form uses the agency form Stimulus controller" do
    admin_login

    get new_admin_agency_path

    assert_response :success
    assert_select "[data-controller='agency-form']"
    assert_select "input#agency_national[data-agency-form-target='national'][data-action='change->agency-form#toggle']"
    assert_select "#council-field[data-agency-form-target='councilField']"
    assert_select "script", text: /agency_national/, count: 0

    get edit_admin_agency_path(agencies(:dublin_roads))

    assert_response :success
    assert_select "[data-controller='agency-form']"
  end
end
