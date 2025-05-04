class Category < ApplicationRecord
  validates :name_en,:name_ar,:status,presence: true 
  has_many :products
end
