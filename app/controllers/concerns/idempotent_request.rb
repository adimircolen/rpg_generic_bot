module IdempotentRequest
  extend ActiveSupport::Concern

  IDEMPOTENCY_HEADER = "Idempotency-Key".freeze

  included do
    around_action :with_idempotency
  end

  private

  def with_idempotency
    key = request.headers[IDEMPOTENCY_HEADER].to_s.strip
    return yield if key.blank?

    token = current_api_token
    return yield if token.nil?

    body = request.raw_post.to_s
    body_hash = Digest::SHA256.hexdigest(body)

    record = IdempotencyKey.find_by(
      api_token_id: token.id,
      key: key,
      request_method: request.request_method,
      request_path: request.fullpath
    )

    if record&.response_status.present?
      return render json: record.response_body, status: record.response_status, headers: record.response_headers || {}
    end

    record ||= IdempotencyKey.create!(
      api_token_id: token.id,
      key: key,
      request_method: request.request_method,
      request_path: request.fullpath,
      request_body_sha256: body_hash,
      locked_at: Time.current
    )

    if record.request_body_sha256 != body_hash
      return render json: { error: "Idempotency-Key reuse with different request body" }, status: :conflict
    end

    yield

    record.update!(
      response_status: response.status,
      response_headers: response.headers.to_h.slice("Content-Type"),
      response_body: safe_json_response_body,
      locked_at: nil
    )
  rescue ActiveRecord::RecordNotUnique
    retry
  end

  def safe_json_response_body
    JSON.parse(response.body)
  rescue JSON::ParserError
    { raw: response.body.to_s }
  end
end

