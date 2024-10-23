Rails.application.routes.draw do

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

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
