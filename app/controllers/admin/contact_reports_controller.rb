module Admin
  class ContactReportsController < ApplicationController
    before_action :set_contact_report, only: [:show, :update]

    def index
      @filter = params[:status].presence_in(ContactReport::STATUSES) || "all"
      scope = ContactReport.all
      scope = scope.where(status: @filter) unless @filter == "all"

      @contact_reports = scope.recent
      @pending_count = ContactReport.pending.count
    end

    def show
    end

    def update
      if @contact_report.update(contact_report_params)
        redirect_to admin_contact_reports_path, notice: "Report updated"
      else
        render :show, status: :unprocessable_entity
      end
    end

    private

    def set_contact_report
      @contact_report = ContactReport.find(params[:id])
    end

    def contact_report_params
      params.require(:contact_report).permit(:status, :admin_notes)
    end
  end
end
