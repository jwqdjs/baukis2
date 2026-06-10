Rails.application.routes.draw do
  root 'customer/programs#index'

  namespace :staff do
    resource :session, only: [:new, :create, :destroy]
    resource :password, only: [:show, :edit, :update] do
      patch :confirm, on: :member
    end
    resources :customers do
      collection do
        get :search
      end
    end
  end

  namespace :admin do
    root 'top#index'
    get 'login' => 'sessions#new', as: :login
    resource :session, only: [:create, :destroy]
    resources :staff_members do
      resources :staff_events, only: [:index]
    end
    resources :programs
    resources :administrators
  end

  namespace :customer do
    root 'top#index'
    get 'login' => 'sessions#new', as: :login
    resource :session, only: [:create, :destroy]
    resource :password, only: [:edit, :update]
    resources :programs, only: [:index, :show] do
      resource :entries, only: [:create]
    end
  end
end
