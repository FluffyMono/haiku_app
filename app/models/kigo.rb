class Kigo < ApplicationRecord
  validates :word, presence: true
  has_many :post
end
