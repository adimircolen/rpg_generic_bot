FactoryBot.define do
  factory :community do
    discord_guild_id { "MyString" }
    name { "MyString" }
    default_timezone { "MyString" }
    max_character_level { 1 }
    xp_policy { 1 }
    reward_policy { 1 }
    is_active { false }
  end
end
