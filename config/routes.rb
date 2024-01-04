Rails.application.routes.draw do

  devise_for :users

  root "artworks#show"

  resources :artworks

  resources :articles, only: [:show]

  resources :contacts, only: [:new, :create]

  namespace :admin do

    concern :deactivatable do
      patch :deactivate, on: :member
      patch :reactivate, on: :member
    end

    root "artworks#index"

    resources :artworks, concerns: :deactivatable do
      resources :artwork_images, concerns: :deactivatable
    end

    resources :articles, except: [:show], concerns: :deactivatable

    resources :users, concerns: :deactivatable

    resources :contacts, only: %i[ index show ]

  end

end
