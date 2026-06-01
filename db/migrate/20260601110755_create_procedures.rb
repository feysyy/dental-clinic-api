class CreateProcedures < ActiveRecord::Migration[8.0]
  def change
    create_table :procedures do |t|
      t.text :description,    null: false
      t.string :dentist_name, null: false
      t.references :appointment, null: false, foreign_key: true

      t.timestamps
    end
  end
end
