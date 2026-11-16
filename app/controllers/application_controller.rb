class ApplicationController < ActionController::Base
  helper_method :current_admin

  private

  def current_admin
    @current_admin ||= session[:admin_id] ? { id: session[:admin_id] } : nil
  end

  def require_admin
    redirect_to admin_login_path unless current_admin
  end
end
