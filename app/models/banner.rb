class Banner < ApplicationRecord
  validates :name,:status,presence: true 
  has_one_attached :image

  def self.ransackable_attributes(auth_object = nil)
    [ "name", "status" ]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
