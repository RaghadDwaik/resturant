class CreateCategories < ActiveRecord::Migration[7.2]
  def change
    create_table :categories do |t|
      t.string :name_en
      t.string :name_ar
      t.string :status
      t.timestamps
    end
  end
end
