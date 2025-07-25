Rails.application.routes.draw do
  
  scope :api, defaults: { format: :json } do
    scope :v1 do
      post 'signup', to: 'api/v1/registrations#create'
      post 'login', to: 'api/v1/sessions#create'
      get 'me', to: 'api/v1/users#me'
    end
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
