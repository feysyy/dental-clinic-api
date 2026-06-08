class ChangeDescriptionNullOnProcedures < ActiveRecord::Migration[8.0]
  def change
    change_column_null :procedures, :description, true
  end
end
