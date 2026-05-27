class CreateXpProgressionRules < ActiveRecord::Migration[8.1]
  def change
    create_table :xp_progression_rules, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.integer :level, null: false
      t.integer :required_total_xp, null: false
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end

    add_index :xp_progression_rules, %i[community_id level], where: "is_active", unique: true, name: "idx_xp_rules_active_unique"
  end
end
