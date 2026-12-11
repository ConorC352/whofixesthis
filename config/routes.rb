Rails.application.routes.draw do
  root "problems#guide"

  get "/browse", to: "problems#index", as: :browse
  get "/stats", to: "stats#index", as: :stats
  get "/stats/counties.geojson", to: "stats#counties_geojson", as: :counties_geojson
  get "/stats/councils.geojson", to: "stats#councils_geojson", as: :councils_geojson
  get "/about", to: "pages#about", as: :about
  get "/privacy", to: "pages#privacy", as: :privacy
  get "/find", to: redirect { |_params, request| request.query_string.present? ? "/?#{request.query_string}" : "/" }, as: :find

  namespace :admin do
    root "dashboard#index"

    resources :categories
    resources :agencies do
      post "toggle_link_ignore", on: :member
    end
    resources :councils
    resources :contact_channels
    resources :contact_reports, only: [:index, :show, :update]

    get "login", to: "sessions#new", as: :login
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy", as: :logout
  end

  get "/problems", to: redirect("/browse"), as: nil
  resources :problems, only: [:show]
  resources :contact_reports, only: [:new, :create], path: "report"
end
