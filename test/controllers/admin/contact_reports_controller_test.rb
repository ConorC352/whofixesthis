require "test_helper"

class Admin::ContactReportsControllerTest < ActionDispatch::IntegrationTest
  setup do
    admin_login
    @report = ContactReport.create!(
      report_type: "suggest_agency",
      subject: "Missing agency",
      message: "Please add an agency for this county",
      page_path: "/problems/1"
    )
  end

  test "index shows pending reports" do
    get admin_contact_reports_path

    assert_response :success
    assert_select "h1", text: "Contact Reports"
    assert_select "a", text: /Missing agency/
  end

  test "dashboard shows the pending report count" do
    get admin_root_path

    assert_response :success
    assert_select "a[href=?]", admin_contact_reports_path, text: /Pending reports/
  end

  test "show displays report details" do
    get admin_contact_report_path(@report)

    assert_response :success
    assert_select "h1", text: "Contact Report"
    assert_select "p", text: /Please add an agency for this county/
  end

  test "update marks a report reviewed" do
    patch admin_contact_report_path(@report), params: {
      contact_report: {
        status: "reviewed",
        admin_notes: "Added to the seed list"
      }
    }

    assert_redirected_to admin_contact_reports_path
    @report.reload
    assert_equal "reviewed", @report.status
    assert_not_nil @report.reviewed_at
    assert_equal "Added to the seed list", @report.admin_notes
  end

  test "filter hides reports with other statuses" do
    @report.update!(status: "dismissed")

    get admin_contact_reports_path(status: "pending")

    assert_response :success
    assert_select "a", text: /Missing agency/, count: 0
  end
end

class Admin::ContactReportsAuthorizationTest < ActionDispatch::IntegrationTest
  test "requires admin login" do
    get admin_contact_reports_path

    assert_redirected_to admin_login_path
  end
end
