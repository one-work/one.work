namespace :e2b do
  resources :instances do
    member do
      post :up
    end
  end
  namespace :my do
    resources :instances
  end
end
