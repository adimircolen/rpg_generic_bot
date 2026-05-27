class CreateCharacterClassProgressions < ActiveRecord::Migration[8.1]
  def change
    create_table :character_class_progressions, id: :uuid do |t|
      t.references :character, null: false, foreign_key: true, type: :uuid
      t.references :game_class, null: false, foreign_key: true, type: :uuid
      t.references :subclass, null: true, foreign_key: true, type: :uuid
      t.integer :level, null: false

      t.timestamps
    end

    add_index :character_class_progressions, %i[character_id game_class_id], unique: true, name: "idx_ccp_character_class_unique"
  end
end
