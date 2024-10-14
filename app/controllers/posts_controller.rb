class PostsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :correct_post,   only: [ :destroy, :edit, :update ]

  def create
    @post = current_user.posts.build(post_params)
    @post.set_image(params[:post][:image])

    if @post.save
      flash[:success] = "俳句が作成されました！"
      redirect_to posts_path
    else

      @kigo = @post.kigo  # newで決定された季語を提供する
      flash[:alart] = "俳句の作成ができませんでした。"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy!
    flash[:success] = "俳句の削除に成功しました。"
    redirect_to posts_path, status: :see_other
  end

  def index
    @pagy, @posts = pagy(Post.latest_order.with_attached_image)
  end

  def new
    @post = current_user.posts.build
    @kigo = Kigo.where(season: current_season).sample
  end

  def edit
  end

  def update
    if @post.update(post_params)
      flash[:success] = "俳句が更新されました！"
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity
      flash[:alart] = "俳句の更新ができませんでした。"
    end
  end

  def show
    @post = Post.find(params[:id])
    @same_kigo_posts = Post.latest_order
      .where.not([ "id = ? or user_id = ?", @post, current_user.id ])
      .merge(Post.latest_order.where(kigo_id: @post.kigo)).limit(4)
  end

  private

    def post_params
      params.require(:post).permit(:image, :line_top, :line_middle, :line_bottom, :kigo_id)
    end

    def correct_post
      @post = current_user.posts.find_by(id: params[:id])
      redirect_to root_url, status: :see_other if @post.nil?
    end

    def current_season
      month = Time.zone.today.month
      if month.between?(3, 5) then
        :spring
      elsif month.between?(6, 8) then
        :summer
      elsif month.between?(9, 10) then
        :fall
      else
        :winter
      end
    end
end
