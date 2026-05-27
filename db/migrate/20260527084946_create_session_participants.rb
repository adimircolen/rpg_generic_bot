class CreateSessionParticipants < ActiveRecord::Migration[8.1]
  def change
    create_table :session_participants, id: :uuid do |t|
      t.references :game_session, null: false, foreign_key: true, type: :uuid
      t.references :character, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.integer :attendance_status, null: false
      t.datetime :joined_at
      t.datetime :left_at
      t.text :notes

      t.timestamps
    end

    add_index :session_participants, %i[game_session_id character_id], unique: true, name: "idx_session_participants_session_character_unique"
  end
end
