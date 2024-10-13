# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

%i[ 暖か 梅 卒業 桜 ].each do |w|
  Kigo.create!(word: w, season: :spring)
end

%i[ アイスクリーム 夏めく 蛍 向日葵 ].each do |w|
  Kigo.create!(word: w, season: :summer)
end

%i[ 月 鈴虫 粟 秋刀魚 ].each do |w|
  Kigo.create!(word: w, season: :fall)
end

%i[ 霜 時雨 クリスマス 雪 ].each do |w|
  Kigo.create!(word: w, season: :winter)
end
