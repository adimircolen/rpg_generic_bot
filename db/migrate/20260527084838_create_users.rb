class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users, id: :uuid do |t|
      t.string :discord_user_id, null: false
      t.string :username
      t.string :display_name
      t.string :email

      t.timestamps
    end

    add_index :users, :discord_user_id, unique: true
  end
end
