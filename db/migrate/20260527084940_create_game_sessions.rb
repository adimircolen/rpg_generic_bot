class CreateGameSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :game_sessions, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.string :title, null: false
      t.string :code
      t.text :description
      t.references :dm_user, null: false, foreign_key: { to_table: :users }, type: :uuid
      t.datetime :scheduled_start_at
      t.datetime :scheduled_end_at
      t.datetime :actual_start_at
      t.datetime :actual_end_at
      t.integer :min_level
      t.integer :max_level
      t.integer :min_players
      t.integer :max_players, null: false
      t.integer :status, null: false
      t.integer :reward_status, null: false
      t.string :location

      t.timestamps
    end

    add_index :game_sessions, %i[community_id status]
    add_index :game_sessions, %i[community_id scheduled_start_at]
  end
end
