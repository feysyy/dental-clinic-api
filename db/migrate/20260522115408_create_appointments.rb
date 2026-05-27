class CreateAppointments < ActiveRecord::Migration[8.0]
  def change
    create_table :appointments do |t|
      t.references :user, foreign_key: true
      t.references :slot, null: false, foreign_key: true
      t.string     :first_name, null: false
      t.string     :last_name, null: false
      t.string     :contact_number, null: false
      t.datetime   :appointment_date, null: false
      t.integer    :status, null: false, default: 0
      t.text       :description

      t.timestamps
    end
  end
end
