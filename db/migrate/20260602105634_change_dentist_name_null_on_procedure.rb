class ChangeDentistNameNullOnProcedure < ActiveRecord::Migration[8.0]
  def change
    change_column_null :procedures, :dentist_name, true
  end
end
