Rails.application.routes.draw do
  devise_for :users
  
  root 'articles#index'


  namespace :api do
    post 'login', to: 'sessions#create'
    post 'register', to: 'sessions#register'
  end

  resources :articles

end
