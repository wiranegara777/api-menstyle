class CartItemSerializer < ActiveModel::Serializer
  attributes :id,
             :product_id,
             :customer_id,
             :quantity


  belongs_to :product, serializer: ProductSerializer
end
