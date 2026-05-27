class CreateSessionApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :session_applications, id: :uuid do |t|
      t.references :game_session, null: false, foreign_key: true, type: :uuid
      t.references :character, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.integer :status, null: false
      t.datetime :applied_at, null: false
      t.datetime :confirmed_at
      t.text :notes

      t.timestamps
    end

    add_index :session_applications, %i[game_session_id character_id], unique: true, name: "idx_session_apps_session_character_unique"
    add_index :session_applications, %i[game_session_id status]
  end
end
