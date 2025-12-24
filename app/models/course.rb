class Course < ApplicationRecord
  belongs_to :teacher, class_name: "User", optional: true, inverse_of: :taught_courses
  has_many :grades, dependent: :destroy
  has_many :students, through: :grades, source: :user

  validates :name, presence: true, length: { maximum: 100 }
  validates :course_code, presence: true, uniqueness: true, length: { maximum: 50 }
  validates :course_type, presence: true
  validates :credit, presence: true
  validates :limit_num, numericality: { greater_than: 0 }, allow_nil: true
  validates :student_num, numericality: { greater_than_or_equal_to: 0 }

  # Returns true if the course has reached capacity.
  def full?
    limit_num.present? && student_num.to_i >= limit_num
  end

  # Returns true if the course can accept another student.
  def can_accept?
    !full?
  end

  # Returns true when this course conflicts with another course's time slots.
  def conflicts_with?(other_course)
    return false if course_time.blank? || other_course.course_time.blank?

    slots = parse_time_slots(course_time)
    other_slots = parse_time_slots(other_course.course_time)
    return false if slots.empty? || other_slots.empty?

    slots.any? do |slot|
      other_slots.any? do |other_slot|
        slot[:day] == other_slot[:day] && ranges_overlap?(slot[:period_range], other_slot[:period_range])
      end
    end
  end

  private

    def parse_time_slots(raw)
      raw.to_s.split(/[,;]+/).filter_map do |part|
        match = part.strip.match(/(?<day>\w+)\s*(?<start>\d+)(?:-(?<finish>\d+))?/i)
        next unless match

        start_period = match[:start].to_i
        finish_period = (match[:finish] || match[:start]).to_i
        { day: match[:day].downcase, period_range: (start_period..finish_period) }
      end
    end

    def ranges_overlap?(a, b)
      a.begin <= b.end && b.begin <= a.end
    end
end
