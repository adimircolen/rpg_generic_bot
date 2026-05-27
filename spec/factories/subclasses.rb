FactoryBot.define do
  factory :subclass do
    game_class { nil }
    name { "MyString" }
    source { "MyString" }
    is_active { false }
  end
end
