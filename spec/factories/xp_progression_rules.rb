FactoryBot.define do
  factory :xp_progression_rule do
    community { nil }
    level { 1 }
    required_total_xp { 1 }
    is_active { false }
  end
end
