class AddAuthorityToUser < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :authority, :string
  end
end
