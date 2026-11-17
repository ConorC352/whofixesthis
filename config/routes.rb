Rails.application.routes.draw do
  root "problems#index"

  get "/stats", to: "stats#index", as: :stats

  namespace :admin do
    root "dashboard#index"

    resources :categories
    resources :agencies
    resources :councils
    resources :contact_channels

    get "login", to: "sessions#new", as: :login
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy", as: :logout
  end

  resources :problems, only: [:index, :show]
end
