FactoryBot.define do
  factory :session_application do
    game_session { nil }
    character { nil }
    user { nil }
    status { 1 }
    applied_at { "2026-05-27 05:49:43" }
    confirmed_at { "2026-05-27 05:49:43" }
    notes { "MyText" }
  end
end
