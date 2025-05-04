class ChangedescriptiontowebsiteInfo < ActiveRecord::Migration[7.2]
  def change
    change_column :website_infos, :description_ar, :text
    change_column :website_infos, :description_en, :text
    
  end
end
