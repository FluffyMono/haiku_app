class PostsController < ApplicationController
  before_action :authenticate_user!, only: [ :create, :destroy, :edit, :update ]
  before_action :correct_post,   only: [ :destroy, :edit, :update ]

  def create
    @post = current_user.posts.build(post_params)
    @post.set_image(params[:post][:image])
    if @post.save
      flash[:success] = "俳句が作成されました！"
      redirect_to root_url
    else
      render :new, status: :unprocessable_entity
      flash[:alart] = "俳句の作成ができませんでした。"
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
  end

  private

    def post_params
      params.require(:post).permit(:image, :line_top, :line_middle, :line_bottom)
    end

    def correct_post
      @post = current_user.posts.find_by(id: params[:id])
      redirect_to root_url, status: :see_other if @post.nil?
    end
end
