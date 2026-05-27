FactoryBot.define do
  factory :reward_band do
    community { nil }
    min_level { 1 }
    max_level { 1 }
    base_xp { 1 }
    base_gold { "9.99" }
    extra_gold_per_hour { "9.99" }
    difficulty_multiplier { "9.99" }
    is_active { false }
  end
end
