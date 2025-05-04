class CreateBanners < ActiveRecord::Migration[7.2]
  def change
    create_table :banners do |t|
      t.string :name
      t.string :image
      t.string :status
      t.timestamps
    end
  end
end
