class RemoveClinicScheduleFromSlots < ActiveRecord::Migration[8.0]
  def change
    remove_reference :slots, :clinic_schedule, null: false, foreign_key: true
  end
end
