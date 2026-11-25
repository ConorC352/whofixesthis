require "net/http"
require "uri"

class AgencyLinkChecker
  MAX_REDIRECTS = 3
  TIMEOUT = 8
  Result = Struct.new(:status, :detail, keyword_init: true)

  def initialize(requester: nil)
    @requester = requester || method(:default_request)
  end

  def call(url)
    return Result.new(status: :skipped, detail: nil) if url.blank?

    uri = URI.parse(url)
    return Result.new(status: :broken, detail: "Invalid URL") unless uri.is_a?(URI::HTTP) && uri.host.present?

    follow(uri, MAX_REDIRECTS)
  rescue URI::InvalidURIError, SocketError, Timeout::Error, Errno::ECONNREFUSED, OpenSSL::SSL::SSLError, IOError => e
    Result.new(status: :error, detail: e.message.to_s.truncate(200))
  end

  private

  attr_reader :requester

  def follow(uri, remaining)
    response = requester.call(uri, method: :head)
    if [405, 501].include?(response.code.to_i)
      response = requester.call(uri, method: :get)
    end

    code = response.code.to_i
    location = response["location"]

    if code.between?(300, 399) && location.present? && remaining.positive?
      target = URI.join(uri, location)
      unless same_site?(uri.host, target.host)
        return Result.new(status: :redirected, detail: "Redirects to #{target.host}")
      end

      return follow(target, remaining - 1)
    end

    return Result.new(status: :ok, detail: nil) if code.between?(200, 299)

    Result.new(status: :broken, detail: "HTTP #{code}")
  end

  def same_site?(from, to)
    normalise_host(from) == normalise_host(to)
  end

  def normalise_host(host)
    host.to_s.downcase.sub(/\Awww\./, "")
  end

  def default_request(uri, method:)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = uri.scheme == "https"
    http.open_timeout = TIMEOUT
    http.read_timeout = TIMEOUT
    request = method == :head ? Net::HTTP::Head.new(uri) : Net::HTTP::Get.new(uri)
    request["User-Agent"] = "WhoFixesThis.ie link checker"
    http.request(request)
  end
end
