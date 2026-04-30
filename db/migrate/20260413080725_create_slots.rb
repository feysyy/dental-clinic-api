class CreateSlots < ActiveRecord::Migration[8.0]
  def change
    create_table :slots do |t|
      t.time :start_time, null: false
      t.time :end_time, null: false
      t.integer :capacity_points, null: false, default: 0
      t.references :clinic, null: false, foreign_key: true

      t.timestamps
    end
  end
end
