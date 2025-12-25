class AuthController < ApplicationController
  skip_before_action :authorize

  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      render json: { token: JwtService.encode(user_id: user.id) }
    else
      render json: { error: "Invalid credentials" }, status: 401
    end
  end
end
