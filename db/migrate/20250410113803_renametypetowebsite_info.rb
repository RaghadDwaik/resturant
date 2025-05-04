class RenametypetowebsiteInfo < ActiveRecord::Migration[7.2]
  def change
    rename_column :website_infos, :type, :website_info_type
  end
end
