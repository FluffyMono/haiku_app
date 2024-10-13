class Post < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  has_many :likes, dependent: :destroy
  validates :line_top, :line_bottom, presence: true, length: { maximum: 7 }
  validates :line_middle, presence: true, length: { maximum: 10 }
  scope :latest_order, -> { order(created_at: :desc) }

  def set_image(image)
    if image.nil?
      image.attach(io: File.open("app/assets/images/sky_clouds_skies_clouds.jpg"), filename: 'bg_image.jpg')
    end
  end

  def liked_by?(user)
    likes.exists?(user_id: user.id)
  end
end
