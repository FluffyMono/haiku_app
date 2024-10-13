Rails.application.routes.draw do
  root "home#index"
  devise_for :users, controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations"
  }
  devise_scope :user do
    get "users/:id/edit", to:     "users/registrations#edit", as: "edit_user"
  end

  resources :users, only: [ :show ]

  resources :posts
end
