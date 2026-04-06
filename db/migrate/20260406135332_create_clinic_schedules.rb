class CreateClinicSchedules < ActiveRecord::Migration[8.0]
  def change
    create_table :clinic_schedules do |t|
      t.integer :day_of_week, null: false
      t.time :open_time, null: false
      t.time :close_time, null: false
      t.references :clinic, null: false, foreign_key: true

      t.timestamps
    end

    add_index :clinic_schedules, [ :clinic_id, :day_of_week ], unique: true
  end
end
