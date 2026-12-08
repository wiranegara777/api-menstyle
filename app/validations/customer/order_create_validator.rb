class Customer
  class OrderCreateValidator
    include ActiveModel::Validations

    attr_accessor :customer_id,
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
                  :items_attributes

    validates :customer_id,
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
              :items_attributes,
              presence: true

    validate :total_valid, if: -> { 
      item_sub_total.present? && 
      shipment_method_fee.present? && 
      payment_method_fee.present? && 
      shipment_discount.present? 
    }

    validate :item_sub_total_valid, if: -> { items_attributes.present? }

    validate :product_stock_valid, if: -> { items_attributes.present? }

    def initialize(attributes)
      @customer_id = attributes[:customer_id]
      @shipment_street_address = attributes[:shipment_street_address]
      @shipment_city = attributes[:shipment_city]
      @shipment_postal_code = attributes[:shipment_postal_code]
      @shipment_note = attributes[:shipment_note]
      @total = attributes[:total]
      @shipment_discount = attributes[:shipment_discount]
      @item_sub_total = attributes[:item_sub_total]
      @shipment_method = attributes[:shipment_method]
      @shipment_method_fee = attributes[:shipment_method_fee]
      @payment_method = attributes[:payment_method] 
      @payment_method_fee = attributes[:payment_method_fee]
      @items_attributes = attributes[:items_attributes]
    end

    private

    def total_valid
      cal_total = item_sub_total + shipment_method_fee + payment_method_fee + shipment_discount

      errors.add(:total, "order total amount is not valid") unless cal_total == total
    end

    def item_sub_total_valid
      sub_total = 0
      items_attributes.each do |item| 
        cal_sub_total = item[:quantity] * item[:price]
        sub_total += cal_sub_total
        
        # validate individual order_item.sub_total amount
        errors.add(:order_item_sub_total, "order item with product id #{item[:product_id]} sub_total amount is not valid") unless cal_sub_total == item[:sub_total]
      end

      # validate order.item_sub_total amount
      errors.add(:item_sub_total, "order item sub total amount is not valid") unless sub_total == item_sub_total
    end

    def product_stock_valid
      items_attributes.each do |item|
        product = Product.find_by(id: item[:product_id])
        is_stock_valid = product.stock >= item[:quantity]

        errors.add(:product_stock, "The remaining product stock of #{product.sku} - #{product.name} is not enough for this order") unless is_stock_valid
      end
    end

  end
end
