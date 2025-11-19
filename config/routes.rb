Rails.application.routes.draw do
  devise_for :users

  resources :users, only: [:show]

  root to: 'blogs#index'
  resources :blogs do
    resources :likes, only: [:create, :destroy]

  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end