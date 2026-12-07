class Customer 
    class Order < ApplicationRecord
        belongs_to :customer

        has_many :items, class_name: "Customer::Order::Item"
        accepts_nested_attributes_for :items
    end
end