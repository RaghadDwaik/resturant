class RemovestatusFromOrderProduct < ActiveRecord::Migration[7.2]
  def change
    change_column_default :order_products, :status, nil
  end
end
