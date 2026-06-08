class RemoveDescriptionFromServices < ActiveRecord::Migration[8.0]
  def change
    remove_column :services, :description, :text
  end
end
