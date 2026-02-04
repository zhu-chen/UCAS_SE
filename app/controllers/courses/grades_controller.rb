module Courses
  class GradesController < ApplicationController
    before_action :logged_in_user
    before_action :set_course
    before_action :set_grade
    before_action :require_course_owner_or_admin

    def update
      if @grade.update(grade_params)
        flash[:success] = "Grade updated."
      else
        flash[:danger] = @grade.errors.full_messages.to_sentence
      end
      redirect_to roster_course_path(@course)
    end

    private

      def set_course
        @course = Course.find(params[:course_id])
      end

      def set_grade
        @grade = @course.grades.find(params[:id])
      end

      def grade_params
        params.require(:grade).permit(:grade)
      end

      def require_course_owner_or_admin
        return if current_user&.admin? || @course.teacher == current_user

        flash[:warning] = "You are not allowed to manage this course."
        redirect_to courses_path
      end
  end
end
