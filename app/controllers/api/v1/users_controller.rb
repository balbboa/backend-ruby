class Api::V1::UsersController < ApplicationController
  before_action :authenticate_user_from_token!

  def me
    render json: current_user, status: :ok
  end

  private

  def authenticate_user_from_token!
    authenticate_with_http_token do |token, _options|
      begin
        decoded_token = JWT.decode(token, Rails.application.credentials.devise_jwt_secret_key!)
        user_id = decoded_token[0]['user_id']
        @current_user = User.find(user_id)
      rescue JWT::DecodeError
        head :unauthorized
      end
    end
    head :unauthorized unless @current_user
  end

  def current_user
    @current_user
  end
end