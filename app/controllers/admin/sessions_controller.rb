module Admin
  class SessionsController < ::ApplicationController
    skip_before_action :require_admin, only: [:new, :create]

    def new
    end

    def create
      password = params[:password]
      if password == ENV.fetch("ADMIN_PASSWORD", "admin123")
        session[:admin_id] = "admin"
        redirect_to admin_root_path, notice: "Logged in successfully"
      else
        flash.now[:alert] = "Invalid password"
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      session[:admin_id] = nil
      redirect_to root_path, notice: "Logged out successfully"
    end
  end
end
