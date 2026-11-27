require "test_helper"

class ContactReportTest < ActiveSupport::TestCase
  test "valid with required fields" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong")

    assert report.valid?
    assert report.pending?
  end

  test "requires a message" do
    report = ContactReport.new(report_type: "bad_contact", message: "")

    assert_not report.valid?
    assert_includes report.errors[:message], "can't be blank"
  end

  test "rejects an invalid reply email" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", reply_email: "not-an-email")

    assert_not report.valid?
  end

  test "rejects an external page path" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", page_path: "https://example.com/report")

    assert_not report.valid?
    assert_includes report.errors[:page_path], "must be a local path"
  end

  test "strips query parameters from a local page path" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", page_path: "/problems/1?eircode=D02")

    assert report.valid?
    assert_equal "/problems/1", report.page_path
  end

  test "detects a honeypot submission" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", website: "spam.example")

    assert report.spam?
  end

  test "detects an instant submission" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", started_at: (Time.current.to_i - 1).to_s)

    assert report.instant_submission?
    assert report.spam?
  end

  test "does not flag a normal submission as spam" do
    report = ContactReport.new(report_type: "bad_contact", message: "Phone number is wrong", started_at: (Time.current.to_i - 5).to_s)

    assert_not report.spam?
  end

  test "tracks review time and clears it when reopened" do
    report = ContactReport.create!(report_type: "bad_contact", message: "Phone number is wrong")
    assert_nil report.reviewed_at

    report.update!(status: "reviewed")
    assert_not_nil report.reload.reviewed_at

    report.update!(status: "pending")
    assert_nil report.reload.reviewed_at
  end
end
