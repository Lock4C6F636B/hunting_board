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

ActiveRecord::Schema[8.1].define(version: 2026_03_09_211960) do
  create_table "hunters", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image_path"
    t.string "name", null: false
    t.string "origin"
    t.integer "rank", null: false
    t.text "skills"
    t.string "specialization"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_hunters_on_name", unique: true
  end

  create_table "hunts", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date"
    t.bigint "hunters_id", null: false
    t.string "location"
    t.bigint "monsters_id", null: false
    t.text "notes"
    t.date "start_date"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["hunters_id"], name: "index_hunts_on_hunters_id"
    t.index ["monsters_id"], name: "index_hunts_on_monsters_id"
  end

  create_table "monsters", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image_path"
    t.string "name"
    t.string "origin"
    t.string "race", null: false
    t.integer "rank", null: false
    t.text "skills"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_monsters_on_name", unique: true
  end

  add_foreign_key "hunts", "hunters", column: "hunters_id"
  add_foreign_key "hunts", "monsters", column: "monsters_id"
end
