Rails.application.routes.draw do
  root "pages#home"

  get    "/login",   to: "sessions#new"
  post   "/login",   to: "sessions#create"
  delete "/logout",  to: "sessions#destroy"

  # Language switching
  post "/locales", to: "locales#create", as: "set_locale"

  resources :courses do
    member do
      post :select
      delete :drop
      get :roster
      patch :toggle_open
    end

    collection do
      patch :bulk_update
      get "management", to: "courses#courses_management", as: "management"
    end

    resources :grades, only: [ :update ], module: :courses
  end

  get "/timetable", to: "timetables#show"
  get "/credits", to: "credits#show"
  get "/account", to: "users#account"

  resources :users

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
