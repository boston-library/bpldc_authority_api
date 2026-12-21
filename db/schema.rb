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

ActiveRecord::Schema[8.1].define(version: 2026_12_21_170118) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bpldc_authorities", force: :cascade do |t|
    t.string "name", null: false
    t.string "code", null: false
    t.string "base_url"
    t.boolean "subjects", default: false
    t.boolean "genres", default: false
    t.boolean "names", default: false
    t.boolean "geographics", default: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["code"], name: "index_bpldc_authorities_on_code", unique: true
    t.index ["genres"], name: "index_bpldc_authorities_on_genres"
    t.index ["geographics"], name: "index_bpldc_authorities_on_geographics"
    t.index ["names"], name: "index_bpldc_authorities_on_names"
    t.index ["subjects"], name: "index_bpldc_authorities_on_subjects"
  end

  create_table "bpldc_licenses", force: :cascade do |t|
    t.string "label", null: false
    t.string "uri"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["label", "uri"], name: "index_bpldc_licensese_on_label_and_uri_not_null", unique: true, where: "(uri IS NOT NULL)"
  end

  create_table "bpldc_nomenclatures", force: :cascade do |t|
    t.string "label", null: false
    t.string "id_from_auth", null: false
    t.string "type", null: false
    t.bigint "authority_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["authority_id"], name: "index_bpldc_nomenclatures_on_authority_id"
    t.index ["type"], name: "index_bpldc_nomenclatures_on_type"
  end

  create_table "bpldc_rights_statements", force: :cascade do |t|
    t.string "label", null: false
    t.string "uri"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["label", "uri"], name: "index_bpldc_rights_statements_on_label_and_uri_not_null", unique: true, where: "(uri IS NOT NULL)"
  end

  add_foreign_key "bpldc_nomenclatures", "bpldc_authorities", column: "authority_id", on_delete: :nullify
end
