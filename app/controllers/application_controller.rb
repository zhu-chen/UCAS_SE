class ApplicationController < ActionController::Base
  include SessionsHelper

  before_action :set_locale

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

    def set_locale
      # 优先级：session > 用户偏好 > 浏览器语言 > 默认
      if session[:locale].present?
        I18n.locale = session[:locale]
      elsif logged_in? && current_user.respond_to?(:preferred_language) && current_user.preferred_language.present?
        I18n.locale = current_user.preferred_language
      else
        I18n.locale = I18n.default_locale
      end
    end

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
