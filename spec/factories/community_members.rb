FactoryBot.define do
  factory :community_member do
    community { nil }
    user { nil }
    role { 1 }
    is_active { false }
    joined_at { "2026-05-27 05:48:55" }
  end
end
