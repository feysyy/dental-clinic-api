class RemoveCapacityPointsColumnInSlots < ActiveRecord::Migration[8.0]
  def change
    remove_column :slots, :capacity_points, :integer
  end
end
