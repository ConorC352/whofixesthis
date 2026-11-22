class ContactReportsController < ApplicationController
  MAX_REPORTS_PER_HOUR = 5

  before_action :load_rate_limit, only: :create

  def new
    @contact_report = ContactReport.new(page_path: params[:page_path].presence, started_at: Time.current.to_i)
  end

  def create
    @contact_report = ContactReport.new(contact_report_params)

    if @contact_report.spam?
      redirect_to root_path, notice: "Thanks - we've logged your report for review."
      return
    end

    if rate_limited?
      redirect_to root_path, alert: "Thanks - you've submitted enough reports. Please try again later."
      return
    end

    if @contact_report.save
      record_submission
      redirect_to root_path, notice: "Thanks - we've logged your report for review."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def contact_report_params
    params.require(:contact_report).permit(:report_type, :subject, :message, :reply_email, :page_path, :website, :started_at)
  end

  def load_rate_limit
    now = Time.current.to_i
    reset_at = session[:contact_report_reset_at].to_i

    if reset_at.zero? || now > reset_at
      session[:contact_report_count] = 0
      session[:contact_report_reset_at] = now + 1.hour
    end
  end

  def rate_limited?
    session[:contact_report_count].to_i >= MAX_REPORTS_PER_HOUR
  end

  def record_submission
    session[:contact_report_count] = session[:contact_report_count].to_i + 1
  end
end
