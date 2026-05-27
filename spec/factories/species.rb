FactoryBot.define do
  factory :species do
    community { nil }
    name { "MyString" }
    source { "MyString" }
    is_playable { false }
    is_active { false }
  end
end
