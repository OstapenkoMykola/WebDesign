class BooksController < ApplicationController
  before_action :set_book, only: [:show, :edit, :update, :destroy]

  def index
    @search = params[:search]
    @sort = params[:sort] || 'title'

    @books = Book.all
    @books = @books.search_by_title(@search)
    @books = @books.sorted(@sort)
  end

  def show
  end

  def new
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to @book, notice: 'Книга успішно додана.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: 'Книга успішно оновлена.'
    else
      render :edit
    end
  end

  def destroy
    @book.destroy
    redirect_to books_path, notice: 'Книга видалена.'
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author_id, :year, :description)
  end
  
  def import_form
  end

def import
  if params[:file].present?
  
    file_path = Rails.root.join('tmp', params[:file].original_filename)
    File.open(file_path, 'wb') do |file|
      file.write(params[:file].read)
    end

    ImportBooksJob.perform_now(file_path.to_s)

    redirect_to books_path, notice: "Обробка імпорту запущена!"
  else
    redirect_to books_import_path, alert: "Будь ласка, оберіть файл для імпорту."
    end
  end
end
