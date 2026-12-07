module Api
  module V1
    module Customers
        class AddressesController < ApplicationController
            before_action :authenticate_customer

            def index
                addresses = Customer::Address.where(customer_id: current_customer.id)

                render json: addresses
            end

        end
    end
  end
end
