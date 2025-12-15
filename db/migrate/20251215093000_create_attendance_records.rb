class CreateAttendanceRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :attendance_records do |t|
      t.bigint :student_id, null: false
      t.bigint :course_id
      t.date :date, null: false
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :attendance_records, :student_id
    add_index :attendance_records, :course_id
    add_foreign_key :attendance_records, :users, column: :student_id
  end
end
