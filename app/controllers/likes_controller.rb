class LikesController < ApplicationController
    before_action :authenticate_user!, only: [:create, :destroy]

    def create
        post = Post.find(params[:id])
        return if post.user == current_user
        
        @like = current_user.likes.build
        if @like.save
            redirect_to user_posts_path, notice: 'いいねできました'
        else
            flash[:alert] = 'いいねに失敗しました'
        end
    end
    
    def destory
        post = current_user.posts.find(params[:id])
        @like = current_user.likes.find_by(post: post)
        @like.destroy!
        redirect_to user_posts_path, notice: 'いいね解除しました'
    end
end
