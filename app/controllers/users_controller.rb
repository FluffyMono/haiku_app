class UsersController < ApplicationController
  before_action :authenticate_user!, only: [ :show ]

  def show
    @user = User.find(params[:id])
    @posts = current_user.posts.latest_order
  end
  private

  def user_params
    params.require(:user).permit(:id, :name, :email, :image, :profile)
  end
end
