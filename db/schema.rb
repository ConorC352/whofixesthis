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

ActiveRecord::Schema[8.0].define(version: 2026_11_25_000002) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "agencies", force: :cascade do |t|
    t.string "name", null: false
    t.text "description", null: false
    t.string "phone", null: false
    t.string "email"
    t.string "website"
    t.bigint "council_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "national", default: false, null: false
    t.string "twitter_url"
    t.string "source_url"
    t.datetime "last_verified_at"
    t.string "bluesky_url"
    t.string "link_status"
    t.text "link_error"
    t.datetime "link_checked_at"
    t.datetime "link_ignored_at"
    t.index ["council_id"], name: "index_agencies_on_council_id"
    t.index ["last_verified_at"], name: "index_agencies_on_last_verified_at"
    t.index ["link_status"], name: "index_agencies_on_link_status"
    t.index ["name"], name: "index_agencies_on_name", unique: true
    t.index ["national"], name: "index_agencies_on_national"
  end

  create_table "agency_category_mappings", force: :cascade do |t|
    t.bigint "agency_id", null: false
    t.bigint "problem_category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id", "problem_category_id"], name: "index_agency_category_uniqueness", unique: true
    t.index ["agency_id"], name: "index_agency_category_mappings_on_agency_id"
    t.index ["problem_category_id"], name: "index_agency_category_mappings_on_problem_category_id"
  end

  create_table "contact_channels", force: :cascade do |t|
    t.string "contact_type", null: false
    t.string "value", null: false
    t.bigint "agency_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id"], name: "index_contact_channels_on_agency_id"
  end

  create_table "contact_reports", force: :cascade do |t|
    t.string "report_type", default: "bad_contact", null: false
    t.string "status", default: "pending", null: false
    t.string "subject"
    t.text "message", null: false
    t.string "reply_email"
    t.string "page_path"
    t.bigint "agency_id"
    t.bigint "problem_category_id"
    t.bigint "council_id"
    t.text "admin_notes"
    t.datetime "reviewed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agency_id"], name: "index_contact_reports_on_agency_id"
    t.index ["council_id"], name: "index_contact_reports_on_council_id"
    t.index ["created_at"], name: "index_contact_reports_on_created_at"
    t.index ["problem_category_id"], name: "index_contact_reports_on_problem_category_id"
    t.index ["status"], name: "index_contact_reports_on_status"
  end

  create_table "councils", force: :cascade do |t|
    t.string "name", null: false
    t.string "county", null: false
    t.string "website", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_councils_on_name", unique: true
  end

  create_table "lookups", force: :cascade do |t|
    t.string "county", null: false
    t.bigint "problem_category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["county", "created_at"], name: "index_lookups_on_county_and_created_at"
    t.index ["created_at"], name: "index_lookups_on_created_at"
    t.index ["problem_category_id", "created_at"], name: "index_lookups_on_problem_category_id_and_created_at"
    t.index ["problem_category_id"], name: "index_lookups_on_problem_category_id"
  end

  create_table "problem_categories", force: :cascade do |t|
    t.string "name", null: false
    t.text "description", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "email_template"
    t.string "emergency_phone"
    t.text "emergency_guidance"
    t.index ["name"], name: "index_problem_categories_on_name", unique: true
  end

  add_foreign_key "agencies", "councils"
  add_foreign_key "agency_category_mappings", "agencies"
  add_foreign_key "agency_category_mappings", "problem_categories"
  add_foreign_key "contact_channels", "agencies"
  add_foreign_key "contact_reports", "agencies"
  add_foreign_key "contact_reports", "councils"
  add_foreign_key "contact_reports", "problem_categories"
  add_foreign_key "lookups", "problem_categories"
end
