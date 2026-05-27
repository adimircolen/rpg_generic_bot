module ApiTokenAuthentication
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_api_token!
  end

  private

  def current_api_token
    @current_api_token
  end

  def authenticate_api_token!
    header = request.authorization.to_s
    token = header.delete_prefix("Bearer ").presence
    return render_unauthorized("Missing bearer token") if token.blank?

    digest = Digest::SHA256.hexdigest(token)
    api_token = ApiToken.find_by(token_digest: digest)
    return render_unauthorized("Invalid token") if api_token.nil?
    return render_unauthorized("Token revoked") if api_token.revoked_at.present?

    api_token.update_columns(last_used_at: Time.current) # rubocop:disable Rails/SkipsModelValidations
    @current_api_token = api_token
  end

  def render_unauthorized(message)
    render json: { error: message }, status: :unauthorized
  end
end

