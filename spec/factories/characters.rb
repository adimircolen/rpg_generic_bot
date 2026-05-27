FactoryBot.define do
  factory :character do
    community { nil }
    user { nil }
    name { "MyString" }
    species { nil }
    background { nil }
    current_level { 1 }
    current_xp { 1 }
    current_gold { "9.99" }
    status { 1 }
    notes { "MyText" }
  end
end
