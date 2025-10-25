module Api
  module V1
    class BooksController < ApplicationController
      def index
        books = Book.all

        # Фільтр за назвою
        books = books.where('title ILIKE ?', "%#{params[:search]}%") if params[:search].present?

        # Фільтр за author_id
        books = books.where(author_id: params[:author_id]) if params[:author_id].present?

        # Пагінація (з kaminari)
        books = books.page(params[:page]).per(params[:per_page] || 10)

        render json: books
      end

      def show
        book = Book.find(params[:id])
        render json: book
      end
    end
  end
end
