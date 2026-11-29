class ApplicationController < ActionController::Base
  COUNTIES_ORDERED = %w[
    Dublin Cork Galway Limerick Waterford Kildare Meath Wicklow Wexford
    Tipperary Donegal Mayo Kerry Clare Louth Kilkenny Laois Offaly
    Westmeath Roscommon Monaghan Cavan Sligo Leitrim Longford Carlow
  ].freeze

  helper_method :current_admin

  # Rails 8 workaround: provide action_encoding_template method for routing
  def self.action_encoding_template(_action)
    nil
  end

  private

  def current_admin
    @current_admin ||= session[:admin_id] ? { id: session[:admin_id] } : nil
  end

  def require_admin
    redirect_to admin_login_path unless current_admin
  end
end
