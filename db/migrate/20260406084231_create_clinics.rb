class CreateClinics < ActiveRecord::Migration[8.0]
  def change
    create_table :clinics do |t|
      t.text :name, null: false
      t.text :address, null: false
      t.string :phone_number, null: false

      t.timestamps
    end
  end
end
