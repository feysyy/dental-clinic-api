Rails.application.routes.draw do
  devise_for :users,
    path: "",
    path_names: {
      sign_in: "login",
      sign_out: "logout",
      registration: "signup"
    },
    controllers: {
      sessions: "users/sessions",
      registrations: "users/registrations"
    }

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  namespace :api do
    namespace :v1 do
      #admin
      namespace :admin do
        resources :users, only: [ :index, :show, :create, :destroy ]
        resources :appointments, only: [ :index, :show, :update ] do
          resources :procedures, only: [ :create ]
        end
      end
      
      #user
      namespace :user do
        resources :appointments, only: [ :index, :show ]
      end

      #public / shared
      resources :clinics, only: [ :index, :show ] do 
        resources :slots, only: [ :index, :show ]
      end

      resources :appointments, only: [ :index, :create, :update ]
      resources :services, only: [ :index ]
      # get "appointments/:reference_code", to: "appointments#show_by_code"
      resources :appointments, param: :reference_code, only: [ :show ] #same as line 43
    end
  end




  #admin
  # namespace :api do
  #   namespace :v1 do
  #     namespace :admin do
  #       resources :users, only: [ :index, :show, :create, :destroy ]
  #       resources :appointments, only: [ :index, :show, :update ]
  #     end
  #   end
  # end

  # #user appointment
  # namespace :api do
  #   namespace :v1 do
  #     namespace :user do
  #       resources :appointments, only: [ :index, :show ]
  #     end
  #   end
  # end


  # namespace :api do
  #   namespace :v1 do
  #     resources :clinics, only: [ :index, :show ] do 
  #       resources :slots, only: [ :index, :show ]
  #     end

  #     resources :appointments, only: [ :index, :create, :update ]
  #     # get "appointments/:reference_code", to: "appointments#show_by_code"
  #     resources :appointments, param: :reference_code, only: [ :show ] #same as line 39
  #     resources :services, only: [ :index ]
  #   end
  # end
end

