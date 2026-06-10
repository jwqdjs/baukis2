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

ActiveRecord::Schema[8.1].define(version: 2026_06_10_080409) do
  create_table "addresses", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "city", null: false
    t.string "company_name"
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.string "department_name"
    t.string "detail"
    t.string "district", null: false
    t.string "postal_code", null: false
    t.string "province", null: false
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.index ["city"], name: "index_addresses_on_city"
    t.index ["customer_id"], name: "index_addresses_on_customer_id"
    t.index ["type", "province", "city"], name: "index_addresses_on_type_and_province_and_city"
    t.index ["type"], name: "index_addresses_on_type"
  end

  create_table "administrators", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "family_name", default: "", null: false
    t.string "given_name", default: "", null: false
    t.string "password_digest", null: false
    t.boolean "suspended", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_administrators_on_email", unique: true
  end

  create_table "allowed_sources", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "namespace", null: false
    t.integer "octet1", null: false
    t.integer "octet2", null: false
    t.integer "octet3", null: false
    t.integer "octet4", null: false
    t.datetime "updated_at", null: false
    t.boolean "wildcard", default: false, null: false
    t.index ["namespace", "octet1", "octet2", "octet3", "octet4"], name: "index_allowed_sources_on_namespace_and_octets", unique: true
    t.index ["namespace"], name: "index_allowed_sources_on_namespace"
  end

  create_table "customers", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.date "birth_date"
    t.integer "birth_mday"
    t.integer "birth_month"
    t.integer "birth_year"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "family_name", null: false
    t.string "gender"
    t.string "given_name", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["birth_mday"], name: "index_customers_on_birth_mday"
    t.index ["birth_month"], name: "index_customers_on_birth_month"
    t.index ["birth_year"], name: "index_customers_on_birth_year"
    t.index ["email"], name: "index_customers_on_email", unique: true
  end

  create_table "entries", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.boolean "approved", default: false, null: false
    t.boolean "canceled", default: false, null: false
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.bigint "program_id", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_entries_on_customer_id"
    t.index ["program_id", "customer_id"], name: "index_entries_on_program_id_and_customer_id", unique: true
    t.index ["program_id"], name: "index_entries_on_program_id"
  end

  create_table "phones", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "address_id"
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.string "number", null: false
    t.string "number_for_index", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_phones_on_address_id"
    t.index ["customer_id"], name: "index_phones_on_customer_id"
    t.index ["number_for_index"], name: "index_phones_on_number_for_index"
  end

  create_table "programs", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "application_end_time"
    t.datetime "application_start_time", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "max_number_of_participants"
    t.integer "min_number_of_participants"
    t.bigint "registrant_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["application_start_time"], name: "index_programs_on_application_start_time"
    t.index ["registrant_id"], name: "index_programs_on_registrant_id"
  end

  create_table "staff_events", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "occurred_at", null: false
    t.bigint "staff_member_id", null: false
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.index ["staff_member_id"], name: "index_staff_events_on_staff_member_id"
    t.index ["type"], name: "index_staff_events_on_type"
  end

  create_table "staff_members", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.date "end_date"
    t.string "family_name", null: false
    t.string "given_name", null: false
    t.string "password_digest", null: false
    t.date "start_date", null: false
    t.boolean "suspended", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_staff_members_on_email", unique: true
  end

  add_foreign_key "addresses", "customers"
  add_foreign_key "entries", "customers"
  add_foreign_key "entries", "programs"
  add_foreign_key "phones", "addresses"
  add_foreign_key "phones", "customers"
  add_foreign_key "programs", "staff_members", column: "registrant_id"
  add_foreign_key "staff_events", "staff_members"
end
