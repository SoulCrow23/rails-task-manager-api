Rails.application.routes.draw do
  resources :users do
    member do
      get :tasks
    end
  end

  resources :tasks
end