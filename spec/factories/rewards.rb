FactoryBot.define do
  factory :reward do
    community { nil }
    game_session { nil }
    character { nil }
    xp_amount { 1 }
    gold_amount { "9.99" }
    reason { "MyString" }
    notes { "MyText" }
    granted_by_user { nil }
    granted_at { "2026-05-27 05:50:00" }
    status { 1 }
  end
end
