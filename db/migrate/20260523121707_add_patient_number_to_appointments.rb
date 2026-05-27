class AddPatientNumberToAppointments < ActiveRecord::Migration[8.0]
  def change
    add_column :appointments, :patient_number, :string, null: false
    add_index  :appointments, :patient_number, unique: true
  end
end
