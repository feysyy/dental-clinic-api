class AddUniqueIndexToUsersContactNumber < ActiveRecord::Migration[8.0]
  def change
    add_index :users, :contact_number, unique: true
  end
end
