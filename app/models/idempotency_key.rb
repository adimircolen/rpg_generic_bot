class IdempotencyKey < ApplicationRecord
  belongs_to :api_token

  validates :key, presence: true
  validates :request_method, presence: true
  validates :request_path, presence: true
  validates :request_body_sha256, presence: true
end
