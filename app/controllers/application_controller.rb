class ApplicationController < ActionController::Base
  helper_method :current_user

  def current_user
    return nil unless session[:user_id]
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    unless current_user
      redirect_to "/login", alert: "You must be logged in."
    end
  end
end
