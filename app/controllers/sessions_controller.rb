class SessionsController < ApplicationController
  def new
    set_login_background
  end

  def create
    email = params.dig(:session, :email)&.downcase
    user = email.present? ? User.find_by(email: email) : nil
    if user && user.authenticate(params.dig(:session, :password))
      session.delete(:login_attempts)
      log_in user
      redirect_to user
    else
      set_login_background
      attempts = (session[:login_attempts] || 0) + 1
      session[:login_attempts] = attempts
      flash.now[:error] = "密码错误，您已经输入错误#{attempts}次，达到5次后账号将被锁定20分钟。"
      render "new", status: :unprocessable_entity
    end
  end

  def destroy
    log_out
    redirect_to root_url
  end

  private

  def set_login_background
    # Randomly select a background image from d-1.jpg to d-6.jpg
    background_numbers = (1..6).to_a
    random_index = background_numbers.sample
    @background_image = "background/d-#{random_index}.jpg"
  end
end
