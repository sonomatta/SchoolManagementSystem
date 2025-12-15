class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :nam
      t.integer :age
      t.integer :user_role

      t.timestamps
    end
  end
end
