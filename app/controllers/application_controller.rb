class ApplicationController < ActionController::API
  before_action :authorize

  def authorize
    token = request.headers["Authorization"]&.split(" ")&.last
    decoded = JwtService.decode(token)
    @current_user = User.find(decoded["user_id"])
  rescue
    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end