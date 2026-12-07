class Customer
  class OrderSerializer < ActiveModel::Serializer
    attributes :id,
               :customer_id,
               :shipment_street_address,
               :shipment_city,
               :shipment_postal_code,
               :shipment_note,
               :total,
               :shipment_discount,
               :item_sub_total,
               :shipment_method,
               :shipment_method_fee,
               :payment_method,
               :payment_method_fee,
               :payment_method_response


    belongs_to :customer
    has_many :items, each_serializer: Customer::Order::ItemSerializer
  end
end