class ChangeAppointmentDateFromDateTimeToDate < ActiveRecord::Migration[8.0]
  def change
    change_column :appointments, :appointment_date, :date
  end
end
