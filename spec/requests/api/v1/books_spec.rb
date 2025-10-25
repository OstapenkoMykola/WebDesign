require 'rails_helper'

RSpec.describe 'API V1 Books', type: :request do
  let!(:author) { create(:author) }
  let!(:books) { create_list(:book, 5, author: author) }

  describe 'GET /api/v1/books' do
    context 'успішний запит' do
      before { get '/api/v1/books' }

      it 'повертає статус 200' do
        expect(response).to have_http_status(:ok)
      end

      it 'повертає масив книг з правильною структурою' do
        expect(json).to be_an(Array)
        expect(json.first).to include(
          'id' => be_a(Integer),
          'title' => be_a(String),
          'author_name' => be_a(String),
          'published_at' => be_a(String)
        )
      end

      it 'повертає метадані пагінації' do
        expect(json).to have_key('pagination')
        expect(json['pagination']).to include(
          'current_page' => be_a(Integer),
          'total_pages' => be_a(Integer),
          'total_count' => be_a(Integer)
        )
      end
    end

    context 'з фільтром search' do
      let!(:matching_book) { create(:book, title: 'UniqueTitle', author: author) }

      before { get '/api/v1/books', params: { search: 'UniqueTitle' } }

      it 'повертає тільки відповідні книги' do
        expect(json.first['title']).to eq('UniqueTitle')
      end
    end

    context 'з некоректним параметром page' do
      before { get '/api/v1/books', params: { page: 'abc' } }

      it 'повертає статус 200 і порожній масив або відповідний результат' do
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'GET /api/v1/books/:id' do
    context 'успішний запит' do
      let(:book) { books.first }
      before { get "/api/v1/books/#{book.id}" }

      it 'повертає статус 200' do
        expect(response).to have_http_status(:ok)
      end

      it 'повертає структуру книги' do
        expect(json).to include(
          'id' => book.id,
          'title' => book.title,
          'author_name' => book.author.name,
          'published_at' => be_a(String)
        )
      end
    end

    context 'книга не знайдена' do
      before { get "/api/v1/books/999999" }

      it 'повертає статус 404' do
        expect(response).to have_http_status(:not_found)
      end

      it 'повертає відповідь з повідомленням про помилку' do
        expect(json).to include('error' => 'Запис не знайдено')
      end
    end
  end
end
