class Customer
  class Order 
    class ItemSerializer < ActiveModel::Serializer
      attributes :id,
                 :customer_order_id,
                 :product_id,
                 :quantity,
                 :price,
                 :sub_total


      belongs_to :product, serializer: ProductSerializer
    end
  end
end