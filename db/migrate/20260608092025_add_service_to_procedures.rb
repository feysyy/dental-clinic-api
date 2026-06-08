class AddServiceToProcedures < ActiveRecord::Migration[8.0]
  def change
    add_reference :procedures, :service, null: false, foreign_key: true
  end
end
