class Book < ApplicationRecord
  include CoverUploader::Attachment(:cover)
  
  def cover_present?
    cover_url.present?
  end

  def cover_url
    cover.url
  end
  
  # Валідація присутності для title та author
  validates :title, presence: true
  validates :author, presence: true

  # Валідація числа для year у діапазоні 1900..2030
  validates :year, numericality: { only_integer: true, greater_than_or_equal_to: 1900, less_than_or_equal_to: 2030 }
  
  belongs_to :author, optional: true
  
  # Пошук за title
  scope :search_by_title, ->(keyword) {
    where("title ILIKE ?", "%#{keyword}%") if keyword.present?
  }

  # Сортування
  scope :sorted, ->(sort_by = 'title') {
    case sort_by
    when 'year'
      order(year: :asc)
    else
      order(title: :asc)
    end
  }
  
end
