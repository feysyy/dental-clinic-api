class ChangeSlotRelation < ActiveRecord::Migration[8.0]
  def change
    remove_reference :slots, :clinic, foreign_key: true

    add_reference :slots, :clinic_schedule, null: false, foreign_key: true
  end
end
