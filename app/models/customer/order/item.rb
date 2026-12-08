class Customer 
  class Order 
    class Item < ApplicationRecord
      belongs_to :order, 
        class_name: "Customer::Order", 
        foreign_key: "customer_order_id",
        inverse_of: :items
      
      belongs_to :product

      validates :product_id, :quantity, :price, :sub_total, presence: true
    end
  end
end