class UsersController < ApplicationController
  before_action :set_user, only: %i[show edit update destroy]
  before_action :logged_in_user, only: %i[index show edit update destroy account]
  before_action :correct_user, only: %i[show]
  before_action :admin_user, only: %i[index]
  before_action :admin_or_correct_user, only: %i[edit update destroy]

  def new
    @user = User.new
  end

  def index
    @users = User.order(:name)
  end

  def account
    @user = current_user
  end

  def show
  end

  def create
    @user = User.new(user_params)
    if @user.save
      if current_user&.admin?
        flash[:success] = "User created successfully."
        redirect_to users_path
      else
        log_in @user
        flash[:success] = "Welcome to the Course Selection System!"
        redirect_to @user
      end
    else
      render "new", status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(admin_user_params)
      flash[:success] = "User updated successfully."
      redirect_to @user
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if current_user == @user
      flash[:warning] = "You cannot delete your own account."
      return redirect_to users_path
    end

    @user.destroy
    flash[:success] = "User deleted."
    redirect_to users_path
  end

  private

    def set_user
      @user = User.find(params[:id])
    end

    def admin_or_correct_user
      target_user = @user || User.find_by(id: params[:id])
      return if target_user && (current_user?(target_user) || current_user&.admin?)

      flash[:warning] = "You are not authorized to perform this action."
      redirect_to root_url
    end

    def user_params
      permitted = [ :name, :email, :password, :password_confirmation, :num, :major, :department ]
      permitted += [ :admin, :teacher ] if current_user&.admin?
      params.require(:user).permit(permitted)
    end

    def admin_user_params
      permitted = [ :name, :email, :password, :password_confirmation, :num, :major, :department, :admin, :teacher ]
      cleaned = params.require(:user).permit(permitted)
      if cleaned[:password].blank?
        cleaned.delete(:password)
        cleaned.delete(:password_confirmation)
      end
      cleaned
    end
end
