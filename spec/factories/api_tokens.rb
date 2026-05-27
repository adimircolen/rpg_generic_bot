FactoryBot.define do
  factory :api_token do
    token_digest { "MyString" }
    name { "MyString" }
    last_used_at { "2026-05-27 05:50:16" }
    revoked_at { "2026-05-27 05:50:16" }
  end
end
