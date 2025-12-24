class Grade < ApplicationRecord
  belongs_to :user
  belongs_to :course

  validates :user_id, uniqueness: { scope: :course_id }

  after_create_commit :increment_course_student_count
  after_destroy_commit :decrement_course_student_count

  private

    def increment_course_student_count
      course.update_column(:student_num, course.student_num.to_i + 1)
    end

    def decrement_course_student_count
      new_count = [ course.student_num.to_i - 1, 0 ].max
      course.update_column(:student_num, new_count)
    end
end
