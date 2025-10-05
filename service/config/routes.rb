Rails.application.routes.draw do
  # Mount Sidekiq Web UI
  begin
    require 'sidekiq/web'
    mount Sidekiq::Web => '/sidekiq'
  rescue LoadError
  end

  # Defines the root path route ("/")
  root 'application#index'
end
