class CreateServices < ActiveRecord::Migration[8.0]
  def change
    create_table :services do |t|
      t.string :name,      null: false
      t.text :description, null: false
      t.integer :amount,   null: false
      t.integer :points,   null: false

      t.timestamps
    end
  end
end
