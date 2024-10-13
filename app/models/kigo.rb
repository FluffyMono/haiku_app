class Kigo < ApplicationRecord
  validates :word, presence: true
  has_many :post
  enum :season, [ :spring, :summer, :fall, :winter ]
end
