Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  get "/health", to: "health#show"

  resources :users, only: %i[create show]

  resources :communities, only: %i[create show update] do
    get "by-discord-guild/:discord_guild_id", on: :collection, action: :by_discord_guild

    resources :members, only: %i[index show create update]

    resources :characters, only: %i[index show create update] do
      get "ledger", on: :member
      get "rewards", on: :member
    end

    resources :sessions, controller: "game_sessions", only: %i[index show create update] do
      post "publish", on: :member
      post "start", on: :member
      post "complete", on: :member
      post "cancel", on: :member

      resources :participants, controller: "session_participants", only: %i[index create]

      get "rewards", to: "rewards#index_for_session"
      post "rewards/preview", to: "rewards#preview"
      post "rewards/grant", to: "rewards#grant"
    end

    post "rewards/:reward_id/adjust", to: "rewards#adjust"
    post "rewards/:reward_id/reverse", to: "rewards#reverse"
  end

  # Defines the root path route ("/")
  # root "posts#index"
end
