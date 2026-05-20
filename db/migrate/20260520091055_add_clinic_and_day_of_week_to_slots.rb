class AddClinicAndDayOfWeekToSlots < ActiveRecord::Migration[8.0]
  def change
    add_reference :slots, :clinic, null: false, foreign_key: true
    add_column :slots, :day_of_week, :integer
  end
end
