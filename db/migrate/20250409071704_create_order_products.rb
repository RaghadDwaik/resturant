class CreateOrderProducts < ActiveRecord::Migration[6.0]
  def change
    create_table :order_products do |t|
      t.references :product, null: false, foreign_key: true  
      t.references :order, null: false, foreign_key: true    
      t.integer :quantity, null: false                       
      t.decimal :price, precision: 10, scale: 2, null: false   
      t.string :status, default: 'pending'                    
      t.decimal :total_price, precision: 10, scale: 2        
      
      t.timestamps
    end
  end
end
