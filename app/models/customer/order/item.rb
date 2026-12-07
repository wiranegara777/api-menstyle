class Customer 
  class Order 
    class Item < ApplicationRecord
      belongs_to :order, class_name: "Customer::Order", optional: true
      belongs_to :product

      validates :product_id, :quantity, :price, :sub_total, presence: true
    end
  end
end