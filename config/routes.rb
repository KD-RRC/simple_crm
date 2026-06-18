Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  get "/", to: "customers#index", as: "customers"
  get "/customers/alphabetized", to: "customers#alphabetized", as: "alphabetized_customers"
  get "/customers/missing_email", to: "customers#missing_email", as: "missing_email_customers"

  get "up" => "rails/health#show", as: :rails_health_check
end