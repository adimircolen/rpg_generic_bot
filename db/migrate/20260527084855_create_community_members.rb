class CreateCommunityMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :community_members, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.integer :role, null: false
      t.boolean :is_active, null: false, default: true
      t.datetime :joined_at

      t.timestamps
    end

    add_index :community_members, %i[community_id user_id], unique: true
  end
end
