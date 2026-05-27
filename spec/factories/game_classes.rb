FactoryBot.define do
  factory :game_class do
    community { nil }
    name { "MyString" }
    source { "MyString" }
    is_playable { false }
    is_active { false }
  end
end
