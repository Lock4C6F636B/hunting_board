Rails.application.routes.draw do
  root "hunts#index" #starting path
  
  resources :hunters
  resources :monsters
  resources :hunts
end
