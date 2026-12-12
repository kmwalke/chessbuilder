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

ActiveRecord::Schema[8.1].define(version: 2026_12_12_231314) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "decks", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_decks_on_user_id"
  end

  create_table "decks_piece_cards", id: false, force: :cascade do |t|
    t.bigint "deck_id"
    t.bigint "piece_card_id"
    t.index ["deck_id"], name: "index_decks_piece_cards_on_deck_id"
    t.index ["piece_card_id"], name: "index_decks_piece_cards_on_piece_card_id"
  end

  create_table "games", force: :cascade do |t|
    t.integer "host_id", null: false
    t.integer "guest_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "current_player_id", null: false
    t.integer "winner_id"
    t.boolean "check", default: false, null: false
  end

  create_table "move_logs", force: :cascade do |t|
    t.bigint "game_id", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "from", null: false
    t.string "to", null: false
    t.string "piece", null: false
    t.boolean "capture?", default: false, null: false
    t.index ["game_id"], name: "index_move_logs_on_game_id"
    t.index ["user_id"], name: "index_move_logs_on_user_id"
  end

  create_table "piece_cards", force: :cascade do |t|
    t.string "name"
    t.integer "level", default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "host_symbol", null: false
    t.string "guest_symbol", null: false
    t.jsonb "rules", null: false
    t.integer "rank", default: 1, null: false
    t.string "short_name", null: false
    t.index ["short_name", "rank"], name: "index_piece_cards_on_short_name_and_rank", unique: true
  end

  create_table "pieces", force: :cascade do |t|
    t.integer "piece_card_id"
    t.string "player", null: false
    t.integer "game_id", null: false
    t.string "position", null: false
    t.boolean "has_moved?", default: false, null: false
    t.index ["game_id", "position"], name: "index_pieces_on_game_id_and_position", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "motto"
    t.integer "level", default: 0, null: false
    t.string "role", default: "User", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "upgrade_points", default: 0, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "web_push_subscriptions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "endpoint"
    t.string "p256dh_key"
    t.string "auth_key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_web_push_subscriptions_on_user_id"
  end

  add_foreign_key "decks", "users"
  add_foreign_key "move_logs", "games"
  add_foreign_key "move_logs", "users"
  add_foreign_key "web_push_subscriptions", "users"
end
