module Api
    module V1
        class CustomersController < ApplicationController
            before_action :authenticate_customer, only: [:show]

            def show
              render json: current_customer
            end

            def login
              loginValidator = CustomerLoginValidator.new(login_params)

              raise CustomError.new(
                  status: :unprocessable_entity,
                  error: "Unprocessable Entity",
                  message: loginValidator.errors
              ) unless loginValidator.valid?

              # bypass password since already validated before
              customer = Customer.find_by(email: params[:email])

              # create jwt token for authorization
              token = Knock::AuthToken.new(payload: { sub: customer.id })

              render json: {
                customer: customer,
                token: token.token
              }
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

            def login_params
              params.permit(
                :email,
                :password
              )
            end
        end
    end
end
