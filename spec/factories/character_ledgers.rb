FactoryBot.define do
  factory :character_ledger do
    character { nil }
    community { nil }
    event_type { 1 }
    xp_delta { 1 }
    gold_delta { "9.99" }
    level_before { 1 }
    level_after { 1 }
    related_session { nil }
    related_reward { nil }
    created_by_user { nil }
    created_at { "2026-05-27 05:50:03" }
    reason { "MyText" }
  end
end
