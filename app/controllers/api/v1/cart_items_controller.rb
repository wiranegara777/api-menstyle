module Api
    module V1
        class CartItemsController < ApplicationController
            before_action :authenticate_customer

            def index
              cart_items = current_customer.cart_items.includes(product: :brand)

              render json: cart_items, 
                     each_serializer: CartItemSerializer, 
                     include: [ "product", "product.brand" ]
            end

            def create
              cart_item = CartItem.new(
                product_id: create_params[:product_id],
                customer_id: current_customer.id
              )

              raise CustomError.new(
                    status: :unprocessable_entity,
                    error: "Unprocessable Entity",
                    message: cart_item.errors.messages
              ) unless cart_item.valid?

              cart_item.save!

              render json: cart_item, serializer: CartItemSerializer, status: :created
            end

            # when customer click add/decrease quantity
            def update
              cart_item = current_customer.cart_items.find_by(id: update_params[:id])
              cart_item.quantity = update_params[:quantity]

              if cart_item.quantity <= 0
                cart_item.destroy
                head json: { message: "Cart Item Removed" }, status: :ok
              else
                cart_item.save!
                render json: cart_item, serializer: CartItemSerializer
              end
            end

            def destroy
                cart_item = current_customer.cart_items.find_by(id: params[:id])

                raise CustomError.new(
                    status: :not_found,
                    error: "Not Found",
                    message: { cart_item_id: [ "cart item with id #{params[:id]} not found" ] }
                ) if cart_item.nil?

                cart_item.destroy
                render json: { message: "Cart Item Removed" }, status: :ok
            end

            private

            def create_params
                params.permit(
                  :product_id
                )
            end

            def update_params
              params.permit(
                :id,
                :quantity
              )
            end
        end
    end
end
