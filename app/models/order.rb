class Order < ApplicationRecord
  validates :status,:payment_status,:total_amount,:user_id , presence: true

  belongs_to :user
  has_many :order_products

  def self.ransackable_attributes(auth_object = nil)
    [ "status" ,"customer_name","table_num","user_id","created_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
 
end
