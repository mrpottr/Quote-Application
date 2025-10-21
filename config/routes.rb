Rails.application.routes.draw do
  #get "search/index"
  #get "about/index"
  #get "home/index"
  root "home#index"
  get '/about', to: 'about#index'
  get 'search', to: 'search#index'

  get 'login', to: 'sessions#new' 
  post 'login', to: 'sessions#create' 
  delete 'logout', to: 'sessions#destroy'

  get '/admin', to: 'home#aindex'
  get '/userhome', to: 'home#uindex'
  get '/your-quotes', to: 'home#uquotes'
  get '/favicon.ico', to: redirect('/path/to/your/favicon.ico', status: 301)
  resources :quotes
  resources :categories
  resources :philosophers
  resources :users
  get '/admin/profile', to: 'users#edit_profile', as: 'admin_profile'
  patch '/admin/profile', to: 'users#update_profile'
  get '/profile', to: 'users#edit_profile', as: 'user_profile'
  patch '/profile', to: 'users#update_profile'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
