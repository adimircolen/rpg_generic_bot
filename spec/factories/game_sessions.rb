FactoryBot.define do
  factory :game_session do
    community { nil }
    title { "MyString" }
    code { "MyString" }
    description { "MyText" }
    dm_user { nil }
    scheduled_start_at { "2026-05-27 05:49:40" }
    scheduled_end_at { "2026-05-27 05:49:40" }
    actual_start_at { "2026-05-27 05:49:40" }
    actual_end_at { "2026-05-27 05:49:40" }
    min_level { 1 }
    max_level { 1 }
    min_players { 1 }
    max_players { 1 }
    status { 1 }
    reward_status { 1 }
    location { "MyString" }
  end
end
