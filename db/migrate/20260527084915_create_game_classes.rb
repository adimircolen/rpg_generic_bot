class CreateGameClasses < ActiveRecord::Migration[8.1]
  def change
    create_table :game_classes, id: :uuid do |t|
      t.references :community, null: true, foreign_key: true, type: :uuid
      t.string :name, null: false
      t.string :source
      t.boolean :is_playable, null: false, default: true
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end

    add_index :game_classes, :is_active
  end
end
