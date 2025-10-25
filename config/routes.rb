Rails.application.routes.draw do
  if Rails.env.development?
    mount GraphiQL::Rails::Engine, at: "/graphiql", graphql_path: "/graphql"
  end
  post "/graphql", to: "graphql#execute"
  resources :books
  root 'books#index'

  get 'books/import/book', to: 'books#import_form', as: 'books_import'
  post 'books/import/book', to: 'books#import'
  
  namespace :api do
    namespace :v1 do
      resources :books, only: [:index, :show]
    end
  end
end
