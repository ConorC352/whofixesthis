require "test_helper"
require "net/http"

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

  test "default requester configures HTTPS correctly" do
    http = Struct.new(:use_ssl, :open_timeout, :read_timeout) do
      def request(request)
        FakeResponse.new("200", {})
      end
    end.new
    requested = []
    original_new = Net::HTTP.method(:new)
    Net::HTTP.define_singleton_method(:new) do |*args|
      requested << args
      http
    end

    begin
      result = AgencyLinkChecker.new.call("https://example.com/contact")
      assert_equal :ok, result.status
    ensure
      Net::HTTP.define_singleton_method(:new, original_new)
    end

    assert_equal [["example.com", 443]], requested
    assert_equal true, http.use_ssl
    assert_equal AgencyLinkChecker::TIMEOUT, http.open_timeout
    assert_equal AgencyLinkChecker::TIMEOUT, http.read_timeout
  end

  test "blank urls are skipped" do
    checker = AgencyLinkChecker.new(requester: ->(uri, method:) { flunk("should not request") })

    result = checker.call("")

    assert_equal :skipped, result.status
  end
end
