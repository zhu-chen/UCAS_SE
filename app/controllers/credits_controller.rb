class CreditsController < ApplicationController
  before_action :logged_in_user
  before_action :require_student

  def show
    @credits = current_user.calculate_credits
    @courses = current_user.selected_courses.includes(:teacher).order(:course_type, :name)
  end

  private

    def require_student
      return if current_user&.student?

      flash[:warning] = "Only students can view credits."
      redirect_to root_path
    end
end
