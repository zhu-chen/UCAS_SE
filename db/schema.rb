# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_02_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "courses", force: :cascade do |t|
    t.string "class_room"
    t.string "course_code"
    t.string "course_time"
    t.string "course_type"
    t.string "course_week"
    t.datetime "created_at", null: false
    t.string "credit"
    t.string "exam_type"
    t.integer "limit_num"
    t.string "name"
    t.boolean "open", default: false
    t.integer "student_num", default: 0
    t.integer "teacher_id"
    t.string "teaching_type"
    t.datetime "updated_at", null: false
  end

  create_table "grades", force: :cascade do |t|
    t.integer "course_id"
    t.datetime "created_at", null: false
    t.integer "grade"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["course_id"], name: "index_grades_on_course_id"
    t.index ["user_id"], name: "index_grades_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false
    t.datetime "created_at", null: false
    t.string "department"
    t.string "email"
    t.string "major"
    t.string "name"
    t.string "num"
    t.string "password_digest"
    t.string "preferred_language", default: "en"
    t.string "remember_digest"
    t.boolean "teacher", default: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end
end
