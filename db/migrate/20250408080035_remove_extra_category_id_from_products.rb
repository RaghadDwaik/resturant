class RemoveExtraCategoryIdFromProducts < ActiveRecord::Migration[7.2]
  def change
    remove_column :products, :category_id
  end
end
