class CreateCommunities < ActiveRecord::Migration[8.1]
  def change
    create_table :communities, id: :uuid do |t|
      t.string :discord_guild_id, null: false
      t.string :name, null: false
      t.string :default_timezone, null: false
      t.integer :max_character_level, null: false, default: 20
      t.integer :xp_policy, null: false
      t.integer :reward_policy, null: false
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end

    add_index :communities, :discord_guild_id, unique: true
  end
end
