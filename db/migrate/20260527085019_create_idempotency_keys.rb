class CreateIdempotencyKeys < ActiveRecord::Migration[8.1]
  def change
    create_table :idempotency_keys, id: :uuid do |t|
      t.references :api_token, null: false, foreign_key: true, type: :uuid
      t.string :key, null: false
      t.string :request_method, null: false
      t.string :request_path, null: false
      t.string :request_body_sha256, null: false
      t.integer :response_status
      t.jsonb :response_headers
      t.jsonb :response_body
      t.datetime :locked_at

      t.timestamps
    end

    add_index :idempotency_keys, %i[api_token_id key request_method request_path], unique: true, name: "idx_idempotency_unique"
  end
end
