class ChangePatientNumberToReferenceCode < ActiveRecord::Migration[8.0]
  def change
    rename_column :appointments, :patient_number, :reference_code
  end
end
