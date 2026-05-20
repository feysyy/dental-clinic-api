class DropClinicSchedules < ActiveRecord::Migration[8.0]
  def change
    drop_table :clinic_schedules
  end
end
