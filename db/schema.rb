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

ActiveRecord::Schema[8.1].define(version: 2026_01_23_073240) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "airlines", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "deals", force: :cascade do |t|
    t.bigint "airline_id"
    t.string "code"
    t.datetime "created_at", null: false
    t.date "departure_date"
    t.string "destination"
    t.string "origin"
    t.decimal "price"
    t.datetime "updated_at", null: false
    t.index ["airline_id"], name: "index_deals_on_airline_id"
  end

  create_table "search_jobs", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.text "error_message"
    t.bigint "search_parameter_id", null: false
    t.datetime "started_at"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["search_parameter_id"], name: "index_search_jobs_on_search_parameter_id"
  end

  create_table "search_parameters", force: :cascade do |t|
    t.string "cabin_class"
    t.datetime "created_at", null: false
    t.date "departure_date"
    t.string "destination"
    t.string "origin"
    t.integer "passengers"
    t.date "return_date"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "deals", "airlines"
  add_foreign_key "search_jobs", "search_parameters"
end
