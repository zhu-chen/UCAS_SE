class SessionsController < ApplicationController
  def new
    # Randomly select a background image from d-1.jpg to d-6.jpg
    background_numbers = (1..6).to_a
    random_index = background_numbers.sample
    @background_image = "background/d-#{random_index}.jpg"
  end

  def create
    user = User.find_by(email: params[:session][:email].downcase)
    if user && user.authenticate(params[:session][:password])
      log_in user
      redirect_to user
    else
      flash.now[:danger] = "Invalid email/password combination"
      render "new", status: :unprocessable_entity
    end
  end

  def destroy
    log_out
    redirect_to root_url
  end
end
