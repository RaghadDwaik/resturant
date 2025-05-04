class Product < ApplicationRecord
  validates :name_en,:name_ar,:status,:ingredients_ar,:addition_images,:ingredients_en,:price ,:image, presence: true
  belongs_to :category
  has_one_attached :image
  has_many_attached :addition_images

  scope :published, -> { where(status: PRODUCT_STATUS_PUBLISHED) }

  def self.ransackable_attributes(auth_object = nil)
    [ "name_ar", "name_en", "status" ,"category_id" ]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
