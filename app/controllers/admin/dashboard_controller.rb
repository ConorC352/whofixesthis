module Admin
  class DashboardController < ApplicationController
    def index
      @categories_count = ProblemCategory.count
      @agencies_count = Agency.count
      @councils_count = Council.count
      @contact_channels_count = ContactChannel.count
      @pending_contact_reports_count = ContactReport.pending.count
      @needs_verification_count = Agency.needs_verification.count
      @needs_verification_agencies = Agency.needs_verification.order(:name).limit(10)
      @link_issues_count = Agency.links_needing_attention.count
      @link_issue_agencies = Agency.links_needing_attention.order(:name).limit(10)
    end
  end
end
