class DropBannersTable < ActiveRecord::Migration[7.2]
  def change
    drop_table :banners
  end
end
