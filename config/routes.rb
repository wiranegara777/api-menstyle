Rails.application.routes.draw do
  post 'customer_token' => 'customer_token#create'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  namespace :api, defaults: { format: :json } do
    namespace :v1 do
      namespace :products do
        resources :brands, only: [ :index ]
        resources :categories, only: [ :index ]
        resources :colours, only: [ :index ]
      end

      namespace :customers do
        resources :orders, only: [ :create, :index, :show ]
      end

      post 'customers', to: 'customers#create'
      get 'customers', to: 'customers#show'
      post 'customers/login', to: 'customers#login'
      post 'customer_token', to: 'customer_token#create'

      resources :cart_items, only: [ :index, :create, :update, :destroy ]
      resources :products, only: [ :index, :show ]
    end
  end
end
