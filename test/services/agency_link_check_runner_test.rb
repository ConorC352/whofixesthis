require "test_helper"

class AgencyLinkCheckRunnerTest < ActiveSupport::TestCase
  test "checks present agency urls and stores issues" do
    dublin = agencies(:dublin_roads)
    cork = agencies(:cork_roads)
    dublin.update!(website: "https://good.example", source_url: "https://broken.example", link_ignored_at: 1.day.ago)
    cork.update!(website: nil, source_url: nil)
    requested = []

    checker = lambda do |url|
      requested << url
      if url.include?("good")
        AgencyLinkChecker::Result.new(status: :ok, detail: nil)
      else
        AgencyLinkChecker::Result.new(status: :broken, detail: "HTTP 404")
      end
    end

    summary = AgencyLinkCheckRunner.new(checker: checker).call

    assert_equal({ checked: 1, issues: 0, ignored_issues: 1 }, summary)
    assert_equal ["https://good.example", "https://broken.example"], requested

    dublin.reload
    assert_equal "broken", dublin.link_status
    assert_equal "source_url: HTTP 404", dublin.link_error
    assert_not_nil dublin.link_checked_at
    assert_not_nil dublin.link_ignored_at

    assert_nil cork.reload.link_status
  end

  test "counts active issues separately from ignored issues" do
    dublin = agencies(:dublin_roads)
    cork = agencies(:cork_roads)
    dublin.update!(website: "https://broken.example", source_url: nil, link_ignored_at: nil)
    cork.update!(website: nil, source_url: nil)

    checker = lambda do |_url|
      AgencyLinkChecker::Result.new(status: :broken, detail: "HTTP 404")
    end

    summary = AgencyLinkCheckRunner.new(checker: checker).call

    assert_equal({ checked: 1, issues: 1, ignored_issues: 0 }, summary)
  end
end
