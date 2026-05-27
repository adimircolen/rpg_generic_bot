class CreateCharacterLedgers < ActiveRecord::Migration[8.1]
  def change
    create_table :character_ledgers, id: :uuid do |t|
      t.references :character, null: false, foreign_key: true, type: :uuid
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.integer :event_type, null: false
      t.integer :xp_delta
      t.decimal :gold_delta, precision: 12, scale: 2
      t.integer :level_before
      t.integer :level_after
      t.references :related_session, null: true, foreign_key: { to_table: :game_sessions }, type: :uuid
      t.references :related_reward, null: true, foreign_key: { to_table: :rewards }, type: :uuid
      t.references :created_by_user, null: false, foreign_key: { to_table: :users }, type: :uuid
      t.text :reason

      t.timestamps null: false
    end

    add_index :character_ledgers, %i[character_id created_at]
  end
end
