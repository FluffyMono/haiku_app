class Kigo < ApplicationRecord
  validates :word, presence: true
  has_many :post, dependent: :restrict_with_exception
  enum :season, [ :spring, :summer, :fall, :winter ]
end
