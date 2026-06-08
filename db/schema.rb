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

ActiveRecord::Schema[8.0].define(version: 2026_06_08_092025) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "appointments", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "slot_id", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "contact_number", null: false
    t.date "appointment_date", null: false
    t.integer "status", default: 0, null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "reference_code", null: false
    t.bigint "clinic_id", null: false
    t.bigint "service_id", null: false
    t.index ["clinic_id"], name: "index_appointments_on_clinic_id"
    t.index ["reference_code"], name: "index_appointments_on_reference_code", unique: true
    t.index ["service_id"], name: "index_appointments_on_service_id"
    t.index ["slot_id"], name: "index_appointments_on_slot_id"
    t.index ["user_id"], name: "index_appointments_on_user_id"
  end

  create_table "clinics", force: :cascade do |t|
    t.text "name", null: false
    t.text "address", null: false
    t.string "phone_number", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "procedures", force: :cascade do |t|
    t.text "description"
    t.string "dentist_name"
    t.bigint "appointment_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "service_id", null: false
    t.index ["appointment_id"], name: "index_procedures_on_appointment_id"
    t.index ["service_id"], name: "index_procedures_on_service_id"
  end

  create_table "services", force: :cascade do |t|
    t.string "name", null: false
    t.integer "amount", null: false
    t.integer "points", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "slots", force: :cascade do |t|
    t.time "start_time", null: false
    t.time "end_time", null: false
    t.integer "capacity_points", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "clinic_id", null: false
    t.integer "day_of_week"
    t.index ["clinic_id"], name: "index_slots_on_clinic_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "username", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.date "birthdate", null: false
    t.string "contact_number", null: false
    t.text "address", null: false
    t.integer "role", default: 0, null: false
    t.integer "gender", null: false
    t.string "middle_name"
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "jti", null: false
    t.index ["contact_number"], name: "index_users_on_contact_number", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "appointments", "clinics"
  add_foreign_key "appointments", "services"
  add_foreign_key "appointments", "slots"
  add_foreign_key "appointments", "users"
  add_foreign_key "procedures", "appointments"
  add_foreign_key "procedures", "services"
  add_foreign_key "slots", "clinics"
end
