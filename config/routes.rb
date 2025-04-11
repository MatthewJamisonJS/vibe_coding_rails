Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index" # Update this to point to your actual home controller and action

  # Chat Sessions Routes
  resources :chat_sessions, only: [ :create, :index ] do
    collection do
      get :index # To list all chat sessions
    end
  end

  # Projects Routes
  resources :projects, only: [ :new, :create ]
  # Home Controller Routes
  get "home/index", to: "home#index", as: :home_index

  # Ensure the root path is set correctly
  # This line ensures that the root path is set to the home index action
  # If you have a specific controller and action for the home page, set it here
  # root "home#index" # Uncomment if you have a home controller with an index action

  # Catch-all route for Phlex views if needed
  # match "*path", to: "phlex#show", via: :all, constraints: ->(req) { req.format == :html }

  # Add any additional routes here as needed
  # For example, API routes or other resources
  # Example API routes
  # namespace :api do
  #   resources :projects, only: [:index, :show, :create, :update, :destroy]
  #   resources :users, only: [:index, :show]
  # end

  # Ensure to keep the routes organized and maintainable
end
