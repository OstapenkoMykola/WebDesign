json.array! @books, partial: 'api/v1/books/book', as: :book

json.pagination do
  json.current_page @books.current_page
  json.total_pages @books.total_pages
  json.total_count @books.total_count
end
