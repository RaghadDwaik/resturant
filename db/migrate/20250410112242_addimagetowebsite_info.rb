class AddimagetowebsiteInfo < ActiveRecord::Migration[7.2]
  def change
    add_column :website_infos, :image, :string
  end
end
