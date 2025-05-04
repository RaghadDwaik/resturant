class AddtypetowebsiteInfo < ActiveRecord::Migration[7.2]
  def change
    add_column :website_infos, :type, :string
  end
end
