class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs, id: :uuid do |t|
      t.references :community, null: false, foreign_key: true, type: :uuid
      t.references :actor_user, null: false, foreign_key: { to_table: :users }, type: :uuid
      t.string :action, null: false
      t.string :entity_type, null: false
      t.uuid :entity_id, null: false
      t.jsonb :before
      t.jsonb :after
      t.text :reason

      t.timestamps null: false
    end

    add_index :audit_logs, %i[community_id created_at]
    add_index :audit_logs, %i[entity_type entity_id]
  end
end
