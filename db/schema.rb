# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_27_085019) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pgcrypto"

  create_table "api_tokens", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "last_used_at"
    t.string "name", null: false
    t.datetime "revoked_at"
    t.string "token_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["token_digest"], name: "index_api_tokens_on_token_digest", unique: true
  end

  create_table "audit_logs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "action", null: false
    t.uuid "actor_user_id", null: false
    t.jsonb "after"
    t.jsonb "before"
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.uuid "entity_id", null: false
    t.string "entity_type", null: false
    t.text "reason"
    t.datetime "updated_at", null: false
    t.index ["actor_user_id"], name: "index_audit_logs_on_actor_user_id"
    t.index ["community_id", "created_at"], name: "index_audit_logs_on_community_id_and_created_at"
    t.index ["community_id"], name: "index_audit_logs_on_community_id"
    t.index ["entity_type", "entity_id"], name: "index_audit_logs_on_entity_type_and_entity_id"
  end

  create_table "backgrounds", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "community_id"
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true, null: false
    t.string "name", null: false
    t.string "source"
    t.datetime "updated_at", null: false
    t.index ["community_id"], name: "index_backgrounds_on_community_id"
    t.index ["is_active"], name: "index_backgrounds_on_is_active"
  end

  create_table "character_class_progressions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "character_id", null: false
    t.datetime "created_at", null: false
    t.uuid "game_class_id", null: false
    t.integer "level", null: false
    t.uuid "subclass_id"
    t.datetime "updated_at", null: false
    t.index ["character_id", "game_class_id"], name: "idx_ccp_character_class_unique", unique: true
    t.index ["character_id"], name: "index_character_class_progressions_on_character_id"
    t.index ["game_class_id"], name: "index_character_class_progressions_on_game_class_id"
    t.index ["subclass_id"], name: "index_character_class_progressions_on_subclass_id"
  end

  create_table "character_ledgers", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "character_id", null: false
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.uuid "created_by_user_id", null: false
    t.integer "event_type", null: false
    t.decimal "gold_delta", precision: 12, scale: 2
    t.integer "level_after"
    t.integer "level_before"
    t.text "reason"
    t.uuid "related_reward_id"
    t.uuid "related_session_id"
    t.datetime "updated_at", null: false
    t.integer "xp_delta"
    t.index ["character_id", "created_at"], name: "index_character_ledgers_on_character_id_and_created_at"
    t.index ["character_id"], name: "index_character_ledgers_on_character_id"
    t.index ["community_id"], name: "index_character_ledgers_on_community_id"
    t.index ["created_by_user_id"], name: "index_character_ledgers_on_created_by_user_id"
    t.index ["related_reward_id"], name: "index_character_ledgers_on_related_reward_id"
    t.index ["related_session_id"], name: "index_character_ledgers_on_related_session_id"
  end

  create_table "characters", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "background_id"
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.decimal "current_gold", precision: 12, scale: 2, default: "0.0", null: false
    t.integer "current_level", default: 1, null: false
    t.integer "current_xp", default: 0, null: false
    t.string "name", null: false
    t.text "notes"
    t.uuid "species_id"
    t.integer "status", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["background_id"], name: "index_characters_on_background_id"
    t.index ["community_id", "user_id"], name: "index_characters_on_community_id_and_user_id"
    t.index ["community_id"], name: "index_characters_on_community_id"
    t.index ["species_id"], name: "index_characters_on_species_id"
    t.index ["status"], name: "index_characters_on_status"
    t.index ["user_id"], name: "index_characters_on_user_id"
  end

  create_table "communities", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "default_timezone", null: false
    t.string "discord_guild_id", null: false
    t.boolean "is_active", default: true, null: false
    t.integer "max_character_level", default: 20, null: false
    t.string "name", null: false
    t.integer "reward_policy", null: false
    t.datetime "updated_at", null: false
    t.integer "xp_policy", null: false
    t.index ["discord_guild_id"], name: "index_communities_on_discord_guild_id", unique: true
  end

  create_table "community_members", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true, null: false
    t.datetime "joined_at"
    t.integer "role", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["community_id", "user_id"], name: "index_community_members_on_community_id_and_user_id", unique: true
    t.index ["community_id"], name: "index_community_members_on_community_id"
    t.index ["user_id"], name: "index_community_members_on_user_id"
  end

  create_table "game_classes", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "community_id"
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true, null: false
    t.boolean "is_playable", default: true, null: false
    t.string "name", null: false
    t.string "source"
    t.datetime "updated_at", null: false
    t.index ["community_id"], name: "index_game_classes_on_community_id"
    t.index ["is_active"], name: "index_game_classes_on_is_active"
  end

  create_table "game_sessions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "actual_end_at"
    t.datetime "actual_start_at"
    t.string "code"
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.uuid "dm_user_id", null: false
    t.string "location"
    t.integer "max_level"
    t.integer "max_players", null: false
    t.integer "min_level"
    t.integer "min_players"
    t.integer "reward_status", null: false
    t.datetime "scheduled_end_at"
    t.datetime "scheduled_start_at"
    t.integer "status", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["community_id", "scheduled_start_at"], name: "index_game_sessions_on_community_id_and_scheduled_start_at"
    t.index ["community_id", "status"], name: "index_game_sessions_on_community_id_and_status"
    t.index ["community_id"], name: "index_game_sessions_on_community_id"
    t.index ["dm_user_id"], name: "index_game_sessions_on_dm_user_id"
  end

  create_table "idempotency_keys", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "api_token_id", null: false
    t.datetime "created_at", null: false
    t.string "key", null: false
    t.datetime "locked_at"
    t.string "request_body_sha256", null: false
    t.string "request_method", null: false
    t.string "request_path", null: false
    t.jsonb "response_body"
    t.jsonb "response_headers"
    t.integer "response_status"
    t.datetime "updated_at", null: false
    t.index ["api_token_id", "key", "request_method", "request_path"], name: "idx_idempotency_unique", unique: true
    t.index ["api_token_id"], name: "index_idempotency_keys_on_api_token_id"
  end

  create_table "reward_bands", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.decimal "base_gold", precision: 12, scale: 2, null: false
    t.integer "base_xp", null: false
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.decimal "difficulty_multiplier", precision: 8, scale: 4
    t.decimal "extra_gold_per_hour", precision: 12, scale: 2
    t.boolean "is_active", default: true, null: false
    t.integer "max_level", null: false
    t.integer "min_level", null: false
    t.datetime "updated_at", null: false
    t.index ["community_id", "is_active"], name: "index_reward_bands_on_community_id_and_is_active"
    t.index ["community_id"], name: "index_reward_bands_on_community_id"
  end

  create_table "rewards", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "character_id", null: false
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.uuid "game_session_id", null: false
    t.decimal "gold_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "granted_at", null: false
    t.uuid "granted_by_user_id", null: false
    t.text "notes"
    t.string "reason"
    t.integer "status", null: false
    t.datetime "updated_at", null: false
    t.integer "xp_amount", default: 0, null: false
    t.index ["character_id"], name: "index_rewards_on_character_id"
    t.index ["community_id"], name: "index_rewards_on_community_id"
    t.index ["game_session_id", "character_id"], name: "idx_rewards_session_character_unique", unique: true
    t.index ["game_session_id"], name: "index_rewards_on_game_session_id"
    t.index ["granted_by_user_id"], name: "index_rewards_on_granted_by_user_id"
  end

  create_table "session_applications", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "applied_at", null: false
    t.uuid "character_id", null: false
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.uuid "game_session_id", null: false
    t.text "notes"
    t.integer "status", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["character_id"], name: "index_session_applications_on_character_id"
    t.index ["game_session_id", "character_id"], name: "idx_session_apps_session_character_unique", unique: true
    t.index ["game_session_id", "status"], name: "index_session_applications_on_game_session_id_and_status"
    t.index ["game_session_id"], name: "index_session_applications_on_game_session_id"
    t.index ["user_id"], name: "index_session_applications_on_user_id"
  end

  create_table "session_participants", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.integer "attendance_status", null: false
    t.uuid "character_id", null: false
    t.datetime "created_at", null: false
    t.uuid "game_session_id", null: false
    t.datetime "joined_at"
    t.datetime "left_at"
    t.text "notes"
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["character_id"], name: "index_session_participants_on_character_id"
    t.index ["game_session_id", "character_id"], name: "idx_session_participants_session_character_unique", unique: true
    t.index ["game_session_id"], name: "index_session_participants_on_game_session_id"
    t.index ["user_id"], name: "index_session_participants_on_user_id"
  end

  create_table "species", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "community_id"
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true, null: false
    t.boolean "is_playable", default: true, null: false
    t.string "name", null: false
    t.string "source"
    t.datetime "updated_at", null: false
    t.index ["community_id"], name: "index_species_on_community_id"
    t.index ["is_active"], name: "index_species_on_is_active"
  end

  create_table "subclasses", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "game_class_id", null: false
    t.boolean "is_active", default: true, null: false
    t.string "name", null: false
    t.string "source"
    t.datetime "updated_at", null: false
    t.index ["game_class_id"], name: "index_subclasses_on_game_class_id"
    t.index ["is_active"], name: "index_subclasses_on_is_active"
  end

  create_table "users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "discord_user_id", null: false
    t.string "display_name"
    t.string "email"
    t.datetime "updated_at", null: false
    t.string "username"
    t.index ["discord_user_id"], name: "index_users_on_discord_user_id", unique: true
  end

  create_table "xp_progression_rules", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "community_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true, null: false
    t.integer "level", null: false
    t.integer "required_total_xp", null: false
    t.datetime "updated_at", null: false
    t.index ["community_id", "level"], name: "idx_xp_rules_active_unique", unique: true, where: "is_active"
    t.index ["community_id"], name: "index_xp_progression_rules_on_community_id"
  end

  add_foreign_key "audit_logs", "communities"
  add_foreign_key "audit_logs", "users", column: "actor_user_id"
  add_foreign_key "backgrounds", "communities"
  add_foreign_key "character_class_progressions", "characters"
  add_foreign_key "character_class_progressions", "game_classes"
  add_foreign_key "character_class_progressions", "subclasses"
  add_foreign_key "character_ledgers", "characters"
  add_foreign_key "character_ledgers", "communities"
  add_foreign_key "character_ledgers", "game_sessions", column: "related_session_id"
  add_foreign_key "character_ledgers", "rewards", column: "related_reward_id"
  add_foreign_key "character_ledgers", "users", column: "created_by_user_id"
  add_foreign_key "characters", "backgrounds"
  add_foreign_key "characters", "communities"
  add_foreign_key "characters", "species"
  add_foreign_key "characters", "users"
  add_foreign_key "community_members", "communities"
  add_foreign_key "community_members", "users"
  add_foreign_key "game_classes", "communities"
  add_foreign_key "game_sessions", "communities"
  add_foreign_key "game_sessions", "users", column: "dm_user_id"
  add_foreign_key "idempotency_keys", "api_tokens"
  add_foreign_key "reward_bands", "communities"
  add_foreign_key "rewards", "characters"
  add_foreign_key "rewards", "communities"
  add_foreign_key "rewards", "game_sessions"
  add_foreign_key "rewards", "users", column: "granted_by_user_id"
  add_foreign_key "session_applications", "characters"
  add_foreign_key "session_applications", "game_sessions"
  add_foreign_key "session_applications", "users"
  add_foreign_key "session_participants", "characters"
  add_foreign_key "session_participants", "game_sessions"
  add_foreign_key "session_participants", "users"
  add_foreign_key "species", "communities"
  add_foreign_key "subclasses", "game_classes"
  add_foreign_key "xp_progression_rules", "communities"
end
