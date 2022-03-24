Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"

  root 'artworks#index'

  resources :artworks

  resources :articles, only: [:index, :show]

  namespace :admin do

    root 'artworks#index'

    resources :artworks do
      resources :artwork_images
    end

    resources :articles, except: [:show]

    resources :users

  end

end
