class Addtobanner < ActiveRecord::Migration[7.2]
  def change
    add_column :banners, :name, :string
    add_column :banners, :status, :string
  end
end
