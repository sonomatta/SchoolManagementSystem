class RenameUserIdToTeacherIdInClassRooms < ActiveRecord::Migration[8.1]
  def change
    if column_exists?(:class_rooms, :user_id)
      rename_column :class_rooms, :user_id, :teacher_id
    end
  end
end
