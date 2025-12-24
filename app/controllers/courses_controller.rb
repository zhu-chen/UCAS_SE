class CoursesController < ApplicationController
  before_action :logged_in_user
  before_action :set_course, only: %i[show edit update destroy select drop]
  before_action :require_student, only: %i[select drop]
  before_action :require_course_manager, only: %i[new create]
  before_action :require_course_owner_or_admin, only: %i[edit update destroy]
  before_action :load_teachers, only: %i[new create edit update]

  def index
    @query = params[:q].to_s.strip
    @course_type = params[:course_type]
    @course_type = nil if @course_type.blank? || @course_type == "All"

    scoped = Course.all.order(:course_code)
    scoped = scoped.where("LOWER(name) LIKE ?", "%#{@query.downcase}%") if @query.present?
    scoped = scoped.where(course_type: @course_type) if @course_type

    @selected_courses = current_user.selected_courses.includes(:teacher)
    @available_courses = scoped.where.not(id: @selected_courses.select(:id)).includes(:teacher)
    @course_types = Course.distinct.pluck(:course_type).compact
  end

  def show
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    @course.teacher ||= current_user if current_user.teacher?

    if @course.save
      flash[:success] = "Course created successfully."
      redirect_to @course
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      flash[:success] = "Course updated successfully."
      redirect_to @course
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    flash[:success] = "Course deleted."
    redirect_to courses_path
  end

  def select
    if current_user.selected_courses.exists?(@course.id)
      flash[:info] = "You have already selected this course."
      return redirect_to courses_path
    end

    if @course.full?
      flash[:danger] = "Course has reached its capacity."
      return redirect_to courses_path
    end

    conflict_course = conflicting_course(@course)
    if conflict_course
      flash[:warning] = "Time conflict with #{conflict_course.name} (#{conflict_course.course_time})."
      return redirect_to courses_path
    end

    grade = current_user.grades.build(course: @course)
    if grade.save
      flash[:success] = "Course selected successfully."
    else
      flash[:danger] = grade.errors.full_messages.to_sentence
    end
    redirect_to courses_path
  end

  def drop
    grade = current_user.grades.find_by(course_id: @course.id)
    unless grade
      flash[:warning] = "You are not enrolled in this course."
      return redirect_to courses_path
    end

    grade.destroy
    flash[:success] = "Course dropped successfully."
    redirect_to courses_path
  end

  private

    def set_course
      @course = Course.find(params[:id])
    end

    def load_teachers
      @teachers = User.where(teacher: true).order(:name)
    end

    def course_params
      params.require(:course).permit(:name, :course_code, :course_type, :teaching_type, :exam_type, :credit, :limit_num, :class_room, :course_time, :course_week, :teacher_id, :open)
    end

    def require_student
      return if current_user&.student?

      flash[:warning] = "Only students can perform this action."
      redirect_to courses_path
    end

    def require_course_manager
      return if current_user&.admin? || current_user&.teacher?

      flash[:warning] = "Only teachers or admins can manage courses."
      redirect_to courses_path
    end

    def require_course_owner_or_admin
      return if current_user&.admin? || @course.teacher == current_user

      flash[:warning] = "You are not allowed to manage this course."
      redirect_to courses_path
    end

    def conflicting_course(course)
      current_user.selected_courses.detect { |selected| selected.conflicts_with?(course) }
    end
end
