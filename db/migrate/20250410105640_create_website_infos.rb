class CreateWebsiteInfos < ActiveRecord::Migration[7.2]
  def change
    create_table :website_infos do |t|
      t.string :title_ar
      t.string :title_en
      t.string :description_en
      t.string :description_ar
      t.timestamps
    end
  end
end
