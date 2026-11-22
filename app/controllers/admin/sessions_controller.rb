module Admin
  class SessionsController < ApplicationController
    skip_before_action :require_admin, only: [:new, :create]

    MAX_FAILED_ATTEMPTS = 5
    LOCKOUT_DURATION = 10.minutes

    def new
    end

    def create
      if login_locked?
        flash.now[:alert] = "Too many failed attempts. Try again in a few minutes."
        render :new, status: :too_many_requests
        return
      end

      if valid_password?
        clear_failed_attempts
        session[:admin_id] = "admin"
        redirect_to admin_root_path, notice: "Logged in successfully"
      else
        increment_failed_attempts
        flash.now[:alert] = "Invalid password"
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      session[:admin_id] = nil
      redirect_to root_path, notice: "Logged out successfully"
    end

    private

    def valid_password?
      configured_password = ADMIN_PASSWORD || (Rails.env.production? ? nil : "admin123")
      submitted_password = params[:password].to_s

      configured_password.present? &&
        ActiveSupport::SecurityUtils.secure_compare(submitted_password, configured_password)
    end

    def failed_attempts_key
      "admin_login_failures:#{Digest::SHA256.hexdigest(request.remote_ip.to_s)[0, 16]}"
    end

    def failed_attempts
      Rails.cache.read(failed_attempts_key).to_i
    end

    def login_locked?
      failed_attempts >= MAX_FAILED_ATTEMPTS
    end

    def increment_failed_attempts
      Rails.cache.write(failed_attempts_key, failed_attempts + 1, expires_in: LOCKOUT_DURATION)
    end

    def clear_failed_attempts
      Rails.cache.delete(failed_attempts_key)
    end
  end
end
