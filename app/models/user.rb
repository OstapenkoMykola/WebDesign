class User < ApplicationRecord
  has_many :imports
  
  default to: 'admin@example.com'
end
