class User < ApplicationRecord
  has_many :grades, dependent: :destroy
  has_many :selected_courses, through: :grades, source: :course
  has_many :taught_courses, class_name: "Course", foreign_key: "teacher_id", inverse_of: :teacher, dependent: :nullify

  before_save { self.email = email.downcase }
  validates :name, presence: true, length: { maximum: 50 }
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i
  validates :email, presence: true, length: { maximum: 255 },
                    format: { with: VALID_EMAIL_REGEX },
                    uniqueness: { case_sensitive: false }

  validates :num, presence: true, length: { maximum: 50 }
  validates :major, presence: true, length: { maximum: 50 }
  validates :department, presence: true, length: { maximum: 50 }

  has_secure_password
  validates :password, presence: true, length: { minimum: 6 }, allow_nil: true

  # 角色判断方法
  def student?
    !admin && !teacher
  end

  # 学分统计方法
  def calculate_credits
    courses = selected_courses.to_a
    credits = {
      public_elective: 0.0,
      professional_degree: 0.0,
      total: 0.0
    }

    courses.each do |course|
      credit_value = course.credit.to_f
      case course.course_type&.downcase
      when /公共选修|public.*elective/i
        credits[:public_elective] += credit_value
      when /专业学位|professional.*degree/i
        credits[:professional_degree] += credit_value
      end
      credits[:total] += credit_value
    end

    credits
  end
end
