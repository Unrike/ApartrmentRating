Rails.application.routes.draw do
  devise_for :users
  post "/locale/change", to: "languages#change", as: "change_locale"

  resources :images, only: [ :index, :show ] do
    resources :votes, only: [ :create ]
  end

  get "browse", to: "images#browse", as: "browse"

  get "images/:id/view", to: "images#view", as: "view_image"

  resource :profile, only: [ :show, :edit, :update ]

  namespace :api do
    resources :images, only: [] do
      resources :votes, only: [ :create, :update ]
    end
  end

  root to: "images#index"
end
