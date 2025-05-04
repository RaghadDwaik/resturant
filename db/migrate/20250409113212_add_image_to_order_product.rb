class AddImageToOrderProduct < ActiveRecord::Migration[7.2]
  def change
    add_column :order_products, :image, :string
  end
end
