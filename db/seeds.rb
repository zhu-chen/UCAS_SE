# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clean existing data
puts "Cleaning existing data..."
Grade.destroy_all
Course.destroy_all
User.destroy_all

# Create admin user
puts "Creating admin user..."
admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  num: "ADMIN001",
  major: "Computer Science",
  department: "CS",
  password: "password",
  password_confirmation: "password",
  admin: true,
  teacher: false
)

# Create teachers
puts "Creating teachers..."
teachers = []
3.times do |i|
  teachers << User.create!(
    name: "Teacher #{i + 1}",
    email: "teacher#{i + 1}@example.com",
    num: "TEACH#{"%03d" % (i + 1)}",
    major: [ "Mathematics", "Physics", "Computer Science" ][i],
    department: [ "Science", "Science", "Engineering" ][i],
    password: "password",
    password_confirmation: "password",
    admin: false,
    teacher: true
  )
end

# Create students
puts "Creating students..."
students = []
5.times do |i|
  students << User.create!(
    name: "Student #{i + 1}",
    email: "student#{i + 1}@example.com",
    num: "STU#{"%03d" % (i + 1)}",
    major: [ "Computer Science", "Physics", "Mathematics", "Engineering", "Biology" ][i],
    department: [ "Engineering", "Science", "Science", "Engineering", "Science" ][i],
    password: "password",
    password_confirmation: "password",
    admin: false,
    teacher: false
  )
end

# Create courses
puts "Creating courses..."
courses_data = [
  { name: "Data Structures", code: "CS101", type: "专业学位课", credit: "4", time: "Monday 1-2; Wednesday 1-2", week: "1-16", room: "A101", teacher: teachers[2] },
  { name: "Linear Algebra", code: "MATH201", type: "专业学位课", credit: "3", time: "Tuesday 3-4", week: "1-16", room: "B202", teacher: teachers[0] },
  { name: "Physics I", code: "PHY101", type: "专业学位课", credit: "4", time: "Thursday 1-3", week: "1-16", room: "C303", teacher: teachers[1] },
  { name: "Introduction to Psychology", code: "PSY100", type: "公共选修课", credit: "2", time: "Friday 5-6", week: "1-16", room: "D404", teacher: teachers[0] },
  { name: "Art History", code: "ART100", type: "公共选修课", credit: "2", time: "Monday 7-8", week: "1-16", room: "E505", teacher: teachers[1] },
  { name: "Database Systems", code: "CS201", type: "专业学位课", credit: "3", time: "Wednesday 3-4", week: "1-16", room: "A102", teacher: teachers[2] },
  { name: "Calculus I", code: "MATH101", type: "专业学位课", credit: "5", time: "Tuesday 1-2; Thursday 5-6", week: "1-16", room: "B203", teacher: teachers[0] },
  { name: "English Literature", code: "ENG201", type: "公共选修课", credit: "2", time: "Friday 3-4", week: "1-16", room: "F606", teacher: teachers[1] },
  { name: "Algorithm Design", code: "CS301", type: "专业学位课", credit: "4", time: "Monday 3-4; Wednesday 5-6", week: "1-16", room: "A103", teacher: teachers[2] },
  { name: "Music Appreciation", code: "MUS100", type: "公共选修课", credit: "1", time: "Saturday 1-2", week: "1-16", room: "G707", teacher: teachers[0] }
]

courses = []
courses_data.each do |data|
  courses << Course.create!(
    name: data[:name],
    course_code: data[:code],
    course_type: data[:type],
    teaching_type: "面授",
    exam_type: "闭卷考试",
    credit: data[:credit],
    limit_num: rand(30..50),
    student_num: 0,
    class_room: data[:room],
    course_time: data[:time],
    course_week: data[:week],
    teacher: data[:teacher],
    open: true
  )
end

# Enroll some students in courses
puts "Enrolling students in courses..."
students[0].selected_courses << [ courses[0], courses[1], courses[3] ]
students[1].selected_courses << [ courses[2], courses[6], courses[7] ]
students[2].selected_courses << [ courses[0], courses[5], courses[4] ]

puts "Seed data created successfully!"
puts "Admin: admin@example.com / password"
puts "Teachers: teacher1@example.com, teacher2@example.com, teacher3@example.com / password"
puts "Students: student1@example.com ... student5@example.com / password"
