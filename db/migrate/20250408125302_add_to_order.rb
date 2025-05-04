class AddToOrder < ActiveRecord::Migration[7.2]
  def change
    add_column :orders ,:customer_name ,:string
    add_column :orders , :notes , :text
    add_column :orders , :status , :string
    add_column :orders , :payment_status , :string
    add_column :orders , :table_num , :integer
    add_column :orders , :total_amount , :string
end
end