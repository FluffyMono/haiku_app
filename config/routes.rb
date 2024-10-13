Rails.application.routes.draw do
  root "home#index"
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations',
  }

  resources :posts do
    resource :like, only: [ :create, :destroy ]
  end

  resources :likes, only: %i[index] do
    collection do
      get :ranking
    end
  end
end
