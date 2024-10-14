class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  if ENV["SECRET_KEY_BASE_DUMMY"].nil?
    has_one_attached :image
  end
  has_many :posts, dependent: :destroy
  has_many :likes, dependent: :destroy
  validates :name, presence: true
  validates :profile, length: { maximum: 140 }

  def update_without_current_password(params, *options)
    if params[:password].blank? && params[:password_confirmation].blank?
      params.delete(:password)
      params.delete(:password_confirmation)
    end

    result = update(params, *options)
    clean_up_passwords
    result
  end

  def set_image(image)
    if image.nil?
      self.image.attach(io: File.open("app/assets/images/sky_clouds_skies_clouds.jpg"), filename: "bg_image.jpg")
    end
  end
end
