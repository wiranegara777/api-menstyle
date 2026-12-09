module Api
  module V1
    module Customers
        class OrdersController < ApplicationController
            before_action :authenticate_customer

            def index
              orders = Customer::Order.where(customer_id: current_customer.id)

              render json: orders,
                     each_serializer: Customer::OrderSerializer
            end

            def show
              order = Customer::Order.find_by(id: params[:id])

              raise CustomError.new(
                    status: :not_found,
                    error: "Not Found",
                    message: { product_id: [ "Order with id #{params[:id]} not found" ] }
                ) if order.nil?

              render json: order,
                     serializer: Customer::OrderSerializer
            end

            def create
               orderValidator = Customer::OrderCreateValidator.new(create_params)

               puts(create_params)

                raise CustomError.new(
                      status: :unprocessable_entity,
                      error: "Unprocessable Entity",
                      message: orderValidator.errors
                ) unless orderValidator.valid?

                order = Customer::Order.new(create_params)

                ActiveRecord::Base.transaction do
                  order.items.each do |item|
                    # 1. Update Product Stock quantity
                    product = Product.find_by(id: item.product_id)
                    product.stock-=item.quantity
                    product.save!
                    
                    # 2. Delete Cart Item
                    cartItem = CartItem.find_by(
                      product_id: item.product_id, 
                      customer_id: order.customer_id
                    )
                    cartItem.destroy
                  end
                  
                  # 3. Save the Order into database
                  order.save!
                end

                render json: order,
                       serializer: Customer::OrderSerializer,
                       status: :created
            end

            def create_params
              params.permit(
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
                :payment_method_response,
                items_attributes: [
                  :product_id,
                  :quantity,
                  :price,
                  :sub_total
                ]
              ).merge(customer_id: current_customer.id).to_h
            end

        end
    end
  end
end
