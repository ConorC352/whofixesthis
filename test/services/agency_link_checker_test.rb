require "test_helper"

class AgencyLinkCheckerTest < ActiveSupport::TestCase
  FakeResponse = Struct.new(:code, :headers) do
    def [](key)
      headers[key]
    end
  end

  test "a 200 response is ok" do
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { FakeResponse.new("200", {}) })

    result = checker.call("https://example.com/contact")

    assert_equal :ok, result.status
    assert_nil result.detail
  end

  test "404 and 500 responses are broken" do
    ["404", "500"].each do |code|
      checker = AgencyLinkChecker.new(requester: ->(uri, method:) { FakeResponse.new(code, {}) })

      result = checker.call("https://example.com/contact")

      assert_equal :broken, result.status
      assert_equal "HTTP #{code}", result.detail
    end
  end

  test "a same-site redirect is followed" do
    responses = [
      FakeResponse.new("301", { "location" => "/new-contact" }),
      FakeResponse.new("200", {})
    ]
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { responses.shift })

    result = checker.call("https://www.example.com/contact")

    assert_equal :ok, result.status
    assert_empty responses
  end

  test "a cross-site redirect needs attention" do
    response = FakeResponse.new("302", { "location" => "https://other.example/contact" })
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { response })

    result = checker.call("https://example.com/contact")

    assert_equal :redirected, result.status
    assert_equal "Redirects to other.example", result.detail
  end

  test "network errors become errors" do
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { raise Timeout::Error, "execution expired" })

    result = checker.call("https://example.com/contact")

    assert_equal :error, result.status
    assert_equal "execution expired", result.detail
  end

  test "blank urls are skipped" do
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { flunk("should not request") })

    result = checker.call("")

    assert_equal :skipped, result.status
  end
end
