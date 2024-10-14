class Post < ApplicationRecord
  belongs_to :kigo
  belongs_to :user
  has_one_attached :image do |attachable|
    attachable.variant :card_display, resize_to_limit: [ 200, 200 ]
    attachable.variant :thumbnail, resize_to_limit: [ 100, 100 ]
  end
  has_many :likes, dependent: :destroy
  has_one_attached :image do |attachable|
    attachable.variant :card_display, resize_to_limit: [ 200, 200 ]
    attachable.variant :thumbnail, resize_to_limit: [ 100, 100 ]
  end
  has_many :likes, dependent: :destroy
  validates :line_top, :line_bottom, presence: true, length: { maximum: 7 }
  validates :line_middle, presence: true, length: { maximum: 10 }
  validate :either_line_must_have_kigo
  scope :latest_order, -> { order(created_at: :desc) }
  scope :ordered_by_likes, -> { joins(:likes).group('posts.id').order('COUNT(likes.id) DESC').limit(3) }

  def set_image(image)
    if image.nil?
      self.image.attach(io: File.open("app/assets/images/sky_clouds_skies_clouds.jpg"), filename: "bg_image.jpg")
    end
  end

  def liked_by?(user)
    likes.exists?(user_id: user.id)
  end

  def either_line_must_have_kigo
    return if kigo.nil?

    if (line_top + line_middle + line_bottom).exclude?(kigo.word)
      errors.add(:kigo_id, "(#{kigo.word})が必要です")
    end
  end
end
