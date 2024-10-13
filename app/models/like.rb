class Like < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :user_id, uniqueness: { scope: :post_id,
    message: "１つの投稿に複数いいねできません" }

  scope :default_order, -> { order(:id) }
end
