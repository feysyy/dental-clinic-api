class AddClinicToAppointments < ActiveRecord::Migration[8.0]
  def change
    add_reference :appointments, :clinic, null: false, foreign_key: true
  end
end
