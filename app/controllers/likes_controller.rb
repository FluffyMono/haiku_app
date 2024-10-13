class LikesController < ApplicationController
  before_action :authenticate_user!, only: [ :create, :destroy ]

  def index
    @pagy, @likes = pagy(current_user.likes.preload(:post).default_order)
  end

  def create
    post = Post.find(params[:post_id])
    return if post.user == current_user

    @like = current_user.likes.build(post:)
    if @like.save
      redirect_to post_path(post), notice: 'いいねできました'
    else
      flash[:alert] = 'いいねに失敗しました'
    end
  end

  def destroy
    post = Post.find(params[:post_id])
    @like = current_user.likes.find_by(post: post)
    @like.destroy!
    redirect_to post_path(post), notice: 'いいね解除しました'
  end

  def ranking
    @posts = Post.ordered_by_likes
  end
end
