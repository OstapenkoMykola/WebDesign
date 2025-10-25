module Types
  class AuthorType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :birthdate, String, null: true
    field :books, [Types::BookType], null: false
  end
end
