class CreateRewardBands < ActiveRecord::Migration[8.1]
  def change
    create_table :reward_bands, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.integer :min_level, null: false
      t.integer :max_level, null: false
      t.integer :base_xp, null: false
      t.decimal :base_gold, null: false, precision: 12, scale: 2
      t.decimal :extra_gold_per_hour, precision: 12, scale: 2
      t.decimal :difficulty_multiplier, precision: 8, scale: 4
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end

    add_index :reward_bands, %i[community_id is_active]
  end
end
