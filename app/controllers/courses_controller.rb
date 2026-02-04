class CoursesController < ApplicationController
  before_action :logged_in_user
  before_action :set_course, only: %i[show edit update destroy select drop roster toggle_open]
  before_action :require_student, only: %i[select drop]
  before_action :require_course_manager, only: %i[new create]
  before_action :require_course_owner_or_admin, only: %i[edit update destroy roster toggle_open]
  before_action :admin_user, only: %i[bulk_update]
  before_action :load_teachers, only: %i[new create edit update]

  def index
    if current_user.teacher? || current_user.admin?
      redirect_to management_courses_path
      return
    end

    @query = params[:q].to_s.strip
    @course_type = params[:course_type]
    @course_type = nil if @course_type.blank? || @course_type == "All"

    scoped = Course.where(open: true).order(:course_code)
    scoped = scoped.where("LOWER(name) LIKE ?", "%#{@query.downcase}%") if @query.present?
    scoped = scoped.where(course_type: @course_type) if @course_type

    @selected_courses = current_user.selected_courses.includes(:teacher)
    @available_courses = scoped.where.not(id: @selected_courses.select(:id)).includes(:teacher)
    @course_types = Course.distinct.pluck(:course_type).compact
  end

  def show
  end

  def courses_management
    unless current_user.teacher? || current_user.admin?
      redirect_to courses_path
      return
    end

    if current_user.admin?
      @managed_courses = Course.all.order(:course_code).includes(:teacher)
    else
      @managed_courses = current_user.taught_courses.order(:course_code).includes(:teacher)
    end
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    # For non-admin teachers, always set teacher to current_user
    if current_user.teacher? && !current_user.admin?
      @course.teacher = current_user
    end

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
    # For non-admin teachers, ensure teacher cannot be changed
    params_to_update = course_params
    if current_user.teacher? && !current_user.admin?
      params_to_update = params_to_update.except(:teacher_id)
    end

    if @course.update(params_to_update)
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
    unless @course.open?
      flash[:warning] = "Course is currently closed for selection."
      return redirect_to courses_path
    end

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

  def bulk_update
    course_ids = Array(params[:course_ids]).map(&:to_i).uniq
    action = params[:bulk_action].to_s

    if course_ids.empty?
      flash[:warning] = "Please select at least one course."
      return redirect_to courses_path
    end

    courses = Course.where(id: course_ids)

    case action
    when "open"
      courses.update_all(open: true)
      flash[:success] = "Selected courses opened for selection."
    when "close"
      courses.update_all(open: false)
      flash[:success] = "Selected courses closed for selection."
    when "delete"
      courses.destroy_all
      flash[:success] = "Selected courses deleted."
    else
      flash[:warning] = "Invalid bulk action."
    end

    redirect_to courses_path
  end

  def roster
    @grades = @course.grades.includes(:user).references(:user).order("users.name")
  end

  def toggle_open
    @course.update(open: !@course.open?)
    flash[:success] = @course.open? ? "Course opened for selection." : "Course closed for selection."
    redirect_back(fallback_location: courses_path)
  end

  private

    def set_course
      @course = Course.find(params[:id])
    end

    def load_teachers
      @teachers = User.where(teacher: true).order(:name) if current_user&.admin?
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
