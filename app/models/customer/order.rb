class Customer 
    class Order < ApplicationRecord
        belongs_to :customer

        has_many :items, 
          class_name: "Customer::Order::Item", 
          foreign_key: "customer_order_id",
          inverse_of: :order,
          dependent: :destroy
        
        accepts_nested_attributes_for :items
    end
end