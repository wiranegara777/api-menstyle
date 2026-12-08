class Customer < ApplicationRecord
    has_secure_password

    has_many :addresses, class_name: "Customer::Address"

    has_many :orders, class_name: "Customer::Order"

    has_many :cart_items

    validates :name, :email, :phone, presence: true
end