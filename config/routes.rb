Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"

  root 'artworks#index'

  resources :artworks

  resources :articles, only: [:index, :show]

  resources :contacts, only: [:new, :create]

  namespace :admin do

    concern :deactivatable do
      patch :deactivate, on: :member
      patch :reactivate, on: :member
    end

    root 'artworks#index'

    resources :artworks, concerns: :deactivatable do
      resources :artwork_images, concerns: :deactivatable
    end

    resources :articles, except: [:show], concerns: :deactivatable

    resources :users, concerns: :deactivatable

    resources :contacts, only: %i[ index show ]

  end

end
