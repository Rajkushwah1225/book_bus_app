Rails.application.routes.draw do
  root 'buses#index'
  devise_for :users

  resources :buses, only: [:index, :show] do
    resources :bookings, only: [:new, :create]
  end

  namespace :admin do
    resources :buses
    resources :bookings, only: [:index, :destroy]
  end
end
