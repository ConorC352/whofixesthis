module Admin
  class DashboardController < ApplicationController
    def index
      @categories_count = ProblemCategory.count
      @agencies_count = Agency.count
      @councils_count = Council.count
      @contact_channels_count = ContactChannel.count
      @pending_contact_reports_count = ContactReport.pending.count
    end
  end
end
