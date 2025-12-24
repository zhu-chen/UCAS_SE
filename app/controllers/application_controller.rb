class ApplicationController < ActionController::Base
  include SessionsHelper
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

    def logged_in_user
      return if logged_in?

      flash[:danger] = "Please log in."
      redirect_to login_url
    end

    def correct_user(user = nil)
      target_user = user || @user || User.find_by(id: params[:id])
      return if target_user && (current_user?(target_user) || current_user&.admin?)

      flash[:warning] = "You are not authorized to access this page."
      redirect_to root_url
    end

    def admin_user
      return if current_user&.admin?

      flash[:warning] = "Admin privileges required."
      redirect_to root_url
    end
end
