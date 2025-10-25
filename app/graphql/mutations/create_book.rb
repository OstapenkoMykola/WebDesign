module Mutations
  class CreateBook < BaseMutation
  
    argument :title, String, required: true
    argument :author_id, ID, required: true
    argument :year, Int, required: false

    field :book, Types::BookType, null: true
    field :errors, [String], null: false

def resolve(title:, author_id:, year: nil)
      author = Author.find_by(id: author_id)
      return { book: nil, errors: ['Author not found'] } unless author

      book_params = { title: title, author: author }
      book_params[:year] = year if year.present?

      book = Book.new(book_params)

      if book.save
        { book: book, errors: [] }
      else
        { book: nil, errors: book.errors.full_messages }
      end
    end
  end
end
