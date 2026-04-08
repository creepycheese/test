Rails.application.routes.draw do
  resources :orders, only: [ :create ] do
    member do
      post :complete
      post :cancel
    end
  end
end
