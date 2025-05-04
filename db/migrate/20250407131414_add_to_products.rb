class AddToProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :name_en, :string
    add_column :products, :name_ar, :string
    add_column :products, :price, :string  
    add_column :products, :ingredients_en, :text
    add_column :products, :ingredients_ar, :text
    add_column :products, :status, :string
    add_column :products, :image, :string
    add_column :products, :estimated_time, :string
    add_column :products, :addition_image, :string
  end
end
