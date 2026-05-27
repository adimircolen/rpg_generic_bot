class CreateSubclasses < ActiveRecord::Migration[8.1]
  def change
    create_table :subclasses, id: :uuid do |t|
      t.references :game_class, null: false, foreign_key: true, type: :uuid
      t.string :name, null: false
      t.string :source
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end

    add_index :subclasses, :is_active
  end
end
