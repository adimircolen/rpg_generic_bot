module AuthHelpers
  def api_token_header(plaintext: "test-token")
    digest = Digest::SHA256.hexdigest(plaintext)
    ApiToken.find_or_create_by!(token_digest: digest) { |t| t.name = "spec" }
    { "Authorization" => "Bearer #{plaintext}" }
  end
end

RSpec.configure do |config|
  config.include AuthHelpers, type: :request
end

