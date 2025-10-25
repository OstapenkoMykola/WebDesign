# db/seeds.rb

author1 = Author.create!(name: 'Автор 1', active: true)
author2 = Author.create!(name: 'Автор 2', active: true)
author3 = Author.create!(name: 'Автор 3', active: false)

3.times do |i|
  Book.create!(title: "Книга #{i + 1} автора 1", author: author1, year: 2025)
end

2.times do |i|
  Book.create!(title: "Книга #{i + 1} автора 2", author: author2, year: 2025)
end
