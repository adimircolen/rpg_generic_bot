class ApiToken < ApplicationRecord
  has_many :idempotency_keys, dependent: :delete_all

  validates :token_digest, presence: true, uniqueness: true
  validates :name, presence: true
end
