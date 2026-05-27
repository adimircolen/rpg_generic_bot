FactoryBot.define do
  factory :idempotency_key do
    api_token { nil }
    key { "MyString" }
    request_method { "MyString" }
    request_path { "MyString" }
    request_body_sha256 { "MyString" }
    response_status { 1 }
    response_headers { "" }
    response_body { "" }
    locked_at { "2026-05-27 05:50:19" }
  end
end
