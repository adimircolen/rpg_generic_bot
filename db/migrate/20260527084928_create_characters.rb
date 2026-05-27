class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :name, null: false
      t.references :species, null: true, foreign_key: true, type: :uuid
      t.references :background, null: true, foreign_key: true, type: :uuid
      t.integer :current_level, null: false, default: 1
      t.integer :current_xp, null: false, default: 0
      t.decimal :current_gold, null: false, default: 0, precision: 12, scale: 2
      t.integer :status, null: false
      t.text :notes

      t.timestamps
    end

    add_index :characters, %i[community_id user_id]
    add_index :characters, :status
  end
end
