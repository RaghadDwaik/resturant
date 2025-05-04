class RenameUsersIdToUserIdInOrders < ActiveRecord::Migration[7.2]
  def change
    rename_column :orders, :users_id, :user_id
  end
end
