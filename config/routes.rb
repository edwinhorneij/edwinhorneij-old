Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html

  devise_for :users

  root 'artworks#index'

  resources :artworks

  namespace :admin do

    root 'artworks#index'

    resources :artworks do
      resources :artwork_images
    end

    resources :users

  end


end
