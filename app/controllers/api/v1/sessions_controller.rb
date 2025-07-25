class Api::V1::SessionsController < ApplicationController
  def create
    user = User.find_by_email(params[:user][:email])

    if user && user.authenticate(params[:user][:password])
      token = JWT.encode({ user_id: user.id }, Rails.application.credentials.devise_jwt_secret_key!)
      render json: { token: token }, status: :ok
    else
      render json: { error: 'Invalid email or password' }, status: :unauthorized
    end
  end
end