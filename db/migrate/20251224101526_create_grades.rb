class CreateGrades < ActiveRecord::Migration[8.1]
  def change
    create_table :grades do |t|
      t.integer :course_id
      t.integer :user_id
      t.integer :grade

      t.timestamps
    end
    add_index :grades, :course_id
    add_index :grades, :user_id
  end
end
