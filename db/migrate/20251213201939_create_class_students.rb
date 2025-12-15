class CreateClassStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :class_students do |t|
      t.references :class_room, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
