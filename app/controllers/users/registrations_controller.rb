# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [ :create ]
  before_action :configure_account_update_params, only: [ :update ]
  before_action :correct_user, only: [ :edit ]


  # GET /resource/sign_up
  # def new
  #   super
  # end

  # POST /resource
  # deviseのcreateをオーバーライド
  def create
    build_resource(sign_up_params)

    # 変更点
    resource.set_image(params[:user][:image])

    resource.save
    yield resource if block_given?
    if resource.persisted?
      if resource.active_for_authentication?
        set_flash_message! :notice, :signed_up
        sign_up(resource_name, resource)
        respond_with resource, location: after_sign_up_path_for(resource)
      else
        set_flash_message! :notice, :"signed_up_but_#{resource.inactive_message}"
        expire_data_after_sign_in!
        respond_with resource, location: after_inactive_sign_up_path_for(resource)
      end
    else
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    end
  end

  # GET /resource/edit
  def edit
    @user = User.find(params[:id])
    @image = @user.image
  end


  # PUT /resource
  def update
    return unless @user == current_user
    super
  end

  # DELETE /resource
  # def destroy
  #   super
  # end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  # def cancel
  #   super
  # end

  protected

  # If you have extra params to permit, append them to the sanitizer.
  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :image, :name ])
  end

  # If you have extra params to permit, append them to the sanitizer.
  def configure_account_update_params
    devise_parameter_sanitizer.permit(:account_update, keys: [ :image, :name, :profile ])
  end

  # deviseのupdate_resourceをオーバーライドしてパスワード入力なしでユーザー情報を更新
  # https://qiita.com/tatsuya_rfits5/items/cf022a978f20b8a4f8ea#:~:text=registrations_controller.rb
  def update_resource(resource, params)
    resource.update_without_current_password(params)
  end

  def correct_user
    @user = User.find(params[:id])
    unless @user == current_user
      flash[:alert] = "You have no authority for the page"
      redirect_to(root_url)
    end
  end

  # The path used after sign up.
  def after_sign_up_path_for(resource)
    user_path(resource)
  end

  def after_update_path_for(resource)
    user_path(resource)
  end

  # The path used after sign up for inactive accounts.
  # def after_inactive_sign_up_path_for(resource)
  #   super(resource)
  # end
end
