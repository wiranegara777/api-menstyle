module Api
    module V1
        class CustomersController < ApplicationController
            before_action :authenticate_customer, only: [:show]

            def show
              render json: current_customer
            end

            def create
              customerValidator = CustomerCreateValidator.new(register_params)

              raise CustomError.new(
                    status: :unprocessable_entity,
                    error: "Unprocessable Entity",
                    message: customerValidator.errors
              ) unless customerValidator.valid?

              customer = Customer.new(register_params)
              customer.save

              head :created
            end

            private

            def register_params
                params.permit(
                    :name,
                    :email,
                    :phone,
                    :password
                )
            end
        end
    end
end
