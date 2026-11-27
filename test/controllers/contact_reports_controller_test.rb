require "test_helper"

class ContactReportsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @valid_params = {
      contact_report: {
        report_type: "bad_contact",
        subject: "Kerry County Council - Roads",
        message: "Phone number is wrong",
        reply_email: "user@example.com",
        page_path: "/problems/1?eircode=D02",
        started_at: (Time.current.to_i - 10).to_s,
        website: ""
      }
    }
  end

  test "footer links to the report form" do
    get root_path

    assert_response :success
    assert_select "a[rel='nofollow']", text: /Report bad contact \/ suggest agency/
  end

  test "new renders a compact report form" do
    get new_contact_report_path(page_path: "/problems/1")

    assert_response :success
    assert_select "h1", text: /Report a contact issue/
    assert_select "meta[name='robots'][content='noindex, nofollow']"
    assert_select "input[name='contact_report[page_path]'][value='/problems/1']"
    assert_select "input[name='contact_report[website]']"
  end

  test "new strips query parameters from page path" do
    get new_contact_report_path(page_path: "/problems/1?eircode=D02")

    assert_response :success
    assert_select "input[name='contact_report[page_path]'][value='/problems/1']"
  end

  test "create stores a pending report" do
    assert_difference "ContactReport.count", 1 do
      post contact_reports_path, params: @valid_params
    end

    report = ContactReport.last
    assert_equal "pending", report.status
    assert_equal "bad_contact", report.report_type
    assert_equal "/problems/1", report.page_path
    assert_redirected_to root_path
  end

  test "honeypot submissions are ignored" do
    params = @valid_params.deep_dup
    params[:contact_report][:website] = "spam.example"

    assert_no_difference "ContactReport.count" do
      post contact_reports_path, params: params
    end

    assert_redirected_to root_path
  end

  test "instant submissions are ignored" do
    params = @valid_params.deep_dup
    params[:contact_report][:started_at] = Time.current.to_i.to_s

    assert_no_difference "ContactReport.count" do
      post contact_reports_path, params: params
    end

    assert_redirected_to root_path
  end

  test "invalid reports re-render the form" do
    params = @valid_params.deep_dup
    params[:contact_report][:message] = ""

    assert_no_difference "ContactReport.count" do
      post contact_reports_path, params: params
    end

    assert_response :unprocessable_entity
    assert_select "h1", text: /Report a contact issue/
  end

  test "rate limits repeated submissions" do
    5.times do |index|
      params = @valid_params.deep_dup
      params[:contact_report][:subject] = "Report #{index}"
      post contact_reports_path, params: params
    end

    assert_no_difference "ContactReport.count" do
      post contact_reports_path, params: @valid_params
    end
  end
end
