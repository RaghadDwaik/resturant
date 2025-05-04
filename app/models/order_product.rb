class OrderProduct < ApplicationRecord
  validates :product_id,:order_id,:quantity,:price, presence: true

  belongs_to :order
  belongs_to :product
  has_one_attached :image
end
