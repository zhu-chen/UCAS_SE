class LocalesController < ApplicationController
  def create
    locale = params[:locale]

    # 验证locale是否有效
    if I18n.available_locales.include?(locale.to_sym)
      # 保存到session
      session[:locale] = locale

      # 如果用户已登录，也保存到用户偏好（可选）
      if logged_in? && current_user.respond_to?(:update)
        current_user.update(preferred_language: locale)
      end

      I18n.locale = locale
    end

    # 重定向到来源页面或主页
    redirect_to request.referrer || root_path
  end
end
