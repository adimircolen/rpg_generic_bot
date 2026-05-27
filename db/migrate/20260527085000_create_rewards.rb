class CreateRewards < ActiveRecord::Migration[8.1]
  def change
    create_table :rewards, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.references :game_session, null: false, foreign_key: true, type: :uuid
      t.references :character, null: false, foreign_key: true, type: :uuid
      t.integer :xp_amount, null: false, default: 0
      t.decimal :gold_amount, null: false, default: 0, precision: 12, scale: 2
      t.string :reason
      t.text :notes
      t.references :granted_by_user, null: false, foreign_key: { to_table: :users }, type: :uuid
      t.datetime :granted_at, null: false
      t.integer :status, null: false

      t.timestamps
    end

    add_index :rewards, %i[game_session_id character_id], unique: true, name: "idx_rewards_session_character_unique"
  end
end
