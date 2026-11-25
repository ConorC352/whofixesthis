class AgencyLinkCheckRunner
  FIELDS = %w[website source_url].freeze

  def initialize(checker: AgencyLinkChecker.new)
    @checker = checker
  end

  def call
    checked = 0
    issues = 0

    Agency.find_each do |agency|
      results = FIELDS.filter_map do |field|
        url = agency.public_send(field)
        next if url.blank?

        [field, checker.call(url)]
      end
      next if results.empty?

      failures = results.reject { |_, result| result.status == :ok }
      status = failures.first&.last&.status || :ok
      detail = failures.map { |field, result| "#{field}: #{result.detail.presence || result.status}" }.join("; ").truncate(500)

      agency.update_columns(
        link_status: status.to_s,
        link_error: detail.presence,
        link_checked_at: Time.current
      )

      checked += 1
      issues += 1 if failures.any?
    end

    { checked: checked, issues: issues }
  end

  private

  attr_reader :checker
end
