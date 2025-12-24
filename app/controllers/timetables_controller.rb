class TimetablesController < ApplicationController
  before_action :logged_in_user
  before_action :require_student

  def show
    @courses = current_user.selected_courses.includes(:teacher)
    @timetable = build_timetable(@courses)
  end

  private

    def require_student
      return if current_user&.student?

      flash[:warning] = "Only students can view the timetable."
      redirect_to root_path
    end

    def build_timetable(courses)
      # Initialize a hash with days as keys and periods (1-12) as nested keys
      timetable = {}
      days = %w[monday tuesday wednesday thursday friday saturday sunday]

      courses.each do |course|
        next if course.course_time.blank?

        slots = parse_time_slots(course.course_time)
        slots.each do |slot|
          day_key = slot[:day].downcase
          next unless days.include?(day_key)

          timetable[day_key] ||= {}
          slot[:period_range].each do |period|
            timetable[day_key][period] = course
          end
        end
      end

      timetable
    end

    def parse_time_slots(raw)
      raw.to_s.split(/[,;]+/).filter_map do |part|
        match = part.strip.match(/(?<day>\w+)\s*(?<start>\d+)(?:-(?<finish>\d+))?/i)
        next unless match

        start_period = match[:start].to_i
        finish_period = (match[:finish] || match[:start]).to_i
        { day: match[:day].downcase, period_range: (start_period..finish_period) }
      end
    end
end
