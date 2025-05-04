class RemoveImageFromOrderProducts < ActiveRecord::Migration[7.2]
  def change
    remove_column :order_products, :image, :string
  end
end
