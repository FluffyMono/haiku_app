# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

haikus = [
  # 暖か (春)
  [
    "暖かき 風に乗りたる 花の香よ",
    "暖かし 川の音たち 春の朝",
    "暖かく 鳥の囀る 道歩む",
    "暖かく 麦畑の中 風ひとつ",
    "暖かや 木漏れ日そよぐ 森の道",
    "暖かし 子らの遊び声 空に舞う",
    "暖かき 波打つ海へ 釣り人や",
    "暖かや 花の都に 人の波",
    "暖かし 庭の猫眠る 春の昼",
    "暖かし 帰る燕を 見送れば"
  ],
  # 梅 (春)
  [
    "梅の花 香り漂う 夜明け前",
    "梅咲いて 希望の風に 吹かれけり",
    "梅一輪 小鳥の影が 軒先に",
    "梅匂う 古き庭先 春来たり",
    "梅咲けり 人の集いて 喜ぶ声",
    "梅の花 朝露濡れて 色深し",
    "梅並ぶ 丘の彼方に 人の列",
    "梅一つ 手に取る香り ひと休み",
    "梅の枝 小道を彩る 花の帯",
    "梅咲いて 町の通りも 賑やかに"
  ],
  # 卒業 (春)
  [
    "卒業や 友と分かれて 桜咲く",
    "卒業の 涙の後に 花吹雪",
    "卒業の 背中に春の 風が吹く",
    "卒業と 言葉を交わす 夕日かな",
    "卒業式 後に響くは 鐘の音",
    "卒業の 写真の中に 花満開",
    "卒業し 夢を語るは 桜下",
    "卒業の 歩みを刻む 校庭や",
    "卒業の 未来へ向かう 風の道",
    "卒業の 季節の風に 心踊る"
  ],
  # 桜 (春)
  [
    "桜舞う 心に染みる 夜の風",
    "桜咲く 街の明かりも 柔らかに",
    "桜咲き 心の中に 夢広がる",
    "桜風 花びら舞いし 道歩む",
    "桜雨 ぬれる道には 光さし",
    "桜空 静かに揺れる 月の影",
    "桜咲く 空の彼方に 虹かかる",
    "桜色 やさしく包む 夕の空",
    "桜道 一人歩けば 春の風",
    "桜咲く 丘の彼方に 笑う顔"
  ],
  # アイス (夏)
  [
    "アイスクリーム 口に広がる 夏の味",
    "アイス食う 子らの声高く 空青し",
    "アイスクリーム 溶けゆく手に 夏の午後",
    "アイス舐め 炎天下にも 涼しげに",
    "アイスの香 窓辺に座る 夏の昼",
    "アイス売る 声響く街 夏日和",
    "アイス持つ 手を差し出して 友笑顔",
    "アイス一つ 涼しさ運ぶ 夏の風",
    "アイス舐め 海辺に響く 波の音",
    "アイスクリーム 少しずつ溶け 夏を知る"
  ],
  # 夏 (夏)
  [
    "夏めきて 風の涼しき 朝を知る",
    "夏めく空 光る海辺の 波の音",
    "夏めきて 子らの遊びし 砂浜や",
    "夏めく風 髪をなびかせ 進む道",
    "夏めきて 水の涼しき 川の音",
    "夏めきて 空に舞い上がる 鳥の群れ",
    "夏めく日 木陰の下で 一息つく",
    "夏めく町 汗拭いながら 歩きゆく",
    "夏めく風 緑を揺らす 木々の葉よ",
    "夏めきて 空の彼方に 虹が出る"
  ],
  # 蛍 (夏)
  [
    "蛍飛び 夜空を照らす 光かな",
    "蛍舞う 静かな川に 影揺れて",
    "蛍見て 少年走る 草の道",
    "蛍照らす 水面に映る 月の影",
    "蛍飛ぶ 古き寺院の 静けさよ",
    "蛍灯し 闇夜に浮かぶ 静寂よ",
    "蛍追う 夏の夜風に 鳥の声",
    "蛍飛ぶ 子らの手元に 光さす",
    "蛍待つ 草陰の影に 人集う",
    "蛍の灯 遠くに揺れる 夏の夜"
  ],
  # 向日葵 (夏)
  [
    "向日葵や 空に向かいて 光追う",
    "向日葵 高くそびえし 夏の日よ",
    "向日葵 一面咲きし 野に立ちて",
    "向日葵の 顔をそろえて 風を待つ",
    "向日葵や 光を集めて 笑みを咲く",
    "向日葵 空の広さを 感じたり",
    "向日葵が 夏の空まで 届きたり",
    "向日葵や 丘の彼方に 色揃う",
    "向日葵と 風に揺られる 夏の空",
    "向日葵や 光の中に 君の顔"
  ],
  # 月 (秋)
  [
    "月明かり 影を揺らして 夜の秋",
    "月涼し 風が肌打つ 秋の夜",
    "月光る 水面の波に 揺れながら",
    "月照らす 丘の上には 虫の音よ",
    "月の道 闇を照らして 夢を誘う",
    "月しずく 静けさ深く 森の中",
    "月涼し 窓辺に映る 夜の花",
    "月影に 蛍舞いし 夏の名残",
    "月渡る 夜空の海に 星一つ",
    "月下にて 詩を詠む人 静かなる"
  ],
  # 鈴虫 (秋)
  [
    "鈴虫や 風に乗りゆく 夜の声",
    "鈴虫の 声静かなる 月夜かな",
    "鈴虫の 音に揺られて 寝入りたり",
    "鈴虫や 一人聞きいる 秋の夜",
    "鈴虫の 声に耳寄せ 庭の影",
    "鈴虫や 遠くの風に 音を追う",
    "鈴虫の 声遠ざかる 闇の道",
    "鈴虫の 音に誘われ 人集う",
    "鈴虫や 秋の夜長に 響く声",
    "鈴虫と 共に歩める 夕暮れよ"
  ],
  # 粟 (秋)
  [
    "粟の穂や 秋の風受け 黄金色",
    "粟畑 遠くに揺れる 山の風",
    "粟の実の 熟し光る 秋の畑",
    "粟畑 風に吹かれて 波の音",
    "粟の実や 秋の空高く 広がりぬ",
    "粟畑 稲穂と共に 色鮮やか",
    "粟の穂や 風に揺られて 黄金波",
    "粟穂揺れ 大地を染める 秋の空",
    "粟の実や 実り豊かに 地を照らす",
    "粟の穂に 秋の香漂う 風涼し"
  ],
  # 秋刀魚 (秋)
  [
    "秋刀魚焼く 香り漂う 夕飯よ",
    "秋刀魚焼き 子らの声高く 笑い合う",
    "秋刀魚焼き 夕暮れ空に 煙たち",
    "秋刀魚焼く 父の背中に 風揺れて",
    "秋刀魚の 匂い漂う 町の角",
    "秋刀魚焼き 夕飯の席 和む顔",
    "秋刀魚焼き 夜風に乗りし 香りかな",
    "秋刀魚焼く 団らんの中 笑顔咲く",
    "秋刀魚焼き 煙の先に 秋の月",
    "秋刀魚焼く 手元の塩が 輝けり"
  ],
  # 霜 (冬)
  [
    "霜降りて 白く輝く 朝の道",
    "霜の夜 寒さに包まれ 静かなり",
    "霜の花 冷たき朝の 大地かな",
    "霜降るや 窓に映るは 月の影",
    "霜降りて 草の先まで 白くなり",
    "霜の道 踏みしめ歩む 足音よ",
    "霜降りて 光る大地に 歩む人",
    "霜柱 静かに光る 朝の庭",
    "霜降りて ひと息白く 空高し",
    "霜の夜に 星の光が 照り映える"
  ],
  # 時雨 (冬)
  [
    "時雨降る 空の色変わる 冬の朝",
    "時雨降り 遠くの山に 雲かかる",
    "時雨空 雨音響く 冬の道",
    "時雨や 人の気配も 消える町",
    "時雨降る 木枯らしの音 風の声",
    "時雨止み 冷たい風に 星の光",
    "時雨空 静かに響く 鳥の声",
    "時雨降り 窓辺に映る 秋の影",
    "時雨の音 冬の夜長に 静かなる",
    "時雨降り 雨の匂いに 冬感じ"
  ],
  # クリスマス (冬)
  [
    "クリスマス 光の街に 笑顔咲く",
    "クリスマス 鐘の音響く 街灯り",
    "クリスマス 静かな夜に 星光る",
    "クリスマス プレゼント待つ 子の笑顔",
    "クリスマス 雪の舞い散る 夜の道",
    "クリスマス 歌声響く 家の中",
    "クリスマス イルミネーション 光る空",
    "クリスマス 暖かい手と 手を繋ぐ",
    "クリスマス 雪の降る夜に 夢を見る",
    "クリスマス 子らの笑顔に 幸あれや"
  ],
  # 雪 (冬)
  [
    "雪降りて 静かに包む 夜の街",
    "雪積もり 光の街に 音消えぬ",
    "雪降るや 冬の世界に 静けさよ",
    "雪見つつ 温かき部屋で 茶を飲める",
    "雪舞いて 大地を包む 白き布",
    "雪の朝 足跡一つ 響く音",
    "雪景色 空に広がる 雲の中",
    "雪の音 窓に聞こえる 静けさよ",
    "雪降りて 町の光も 静かなり",
    "雪の道 子らの足音 軽やかに"
  ]
]

# 季語の登録
%i[ 暖か 梅 卒業 桜 ].each do |w|
  Kigo.create!(word: w, season: :spring)
end

%i[ アイス 夏 蛍 向日葵 ].each do |w|
  Kigo.create!(word: w, season: :summer)
end

%i[ 月 鈴虫 粟 秋刀魚 ].each do |w|
  Kigo.create!(word: w, season: :fall)
end

%i[ 霜 時雨 クリスマス 雪 ].each do |w|
  Kigo.create!(word: w, season: :winter)
end

# デモ用ユーザー登録
2.times do |i|
  txt = "demo#{i+1}@d.d"
  user = User.create!(
    email: txt,
    password: txt,
    name: txt,
    profile: txt)
  user.image.attach(io: File.open("app/assets/images/sky_clouds_skies_clouds.jpg"), filename: "sky_clouds_skies_clouds.jpg")
end


10.times do
  # サンプルユーザー登録
  user = User.create!(
    email: Faker::Internet.unique.email,
    password: "password",
    name: Faker::Name.unique.name,
    profile: Faker::Lorem.sentence(word_count: 5))
  user.image.attach(io: File.open("app/assets/images/sky_clouds_skies_clouds.jpg"), filename: "sky_clouds_skies_clouds.jpg")

  # 俳句登録
  haikus.each_with_index do |e, i|
    haiku_a = e.sample.split(" ")

    post = user.posts.create!(
      line_top: haiku_a[0],
      line_middle: haiku_a[1],
      line_bottom: haiku_a[2],
      kigo_id: i + 1)

    if i <= 4
      img_path = "app/assets/images/spring.jpg"
    elsif i <= 8
      img_path = "app/assets/images/summer.jpg"
    elsif i <= 12
      img_path = "app/assets/images/fall.jpg"
    elsif i <= 16
      img_path = "app/assets/images/winter.jpg"
    end
    post.image.attach(io: File.open(img_path), filename: "sky_clouds_skies_clouds.jpg")
  end
end

# いいね登録
User.all.each do |user|
  posts = Post.where.not(user_id: user.id).sample(10)
  posts.each do |post|
    user.likes.create!(post: post)
  end
end
