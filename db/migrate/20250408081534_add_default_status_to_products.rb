class AddDefaultStatusToProducts < ActiveRecord::Migration[7.2]
  def change
    change_column_default :products, :status, PRODUCT_STATUS_UNPUBLISHED
  end
end
