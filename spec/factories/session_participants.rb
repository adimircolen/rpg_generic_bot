FactoryBot.define do
  factory :session_participant do
    game_session { nil }
    character { nil }
    user { nil }
    attendance_status { 1 }
    joined_at { "2026-05-27 05:49:46" }
    left_at { "2026-05-27 05:49:46" }
    notes { "MyText" }
  end
end
