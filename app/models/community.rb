class Community < ApplicationRecord
  has_many :community_members, dependent: :restrict_with_exception
  has_many :users, through: :community_members

  has_many :characters, dependent: :restrict_with_exception
  has_many :game_sessions, dependent: :restrict_with_exception
  has_many :rewards, dependent: :restrict_with_exception
  has_many :character_ledgers, dependent: :restrict_with_exception
  has_many :xp_progression_rules, dependent: :restrict_with_exception
  has_many :reward_bands, dependent: :restrict_with_exception
  has_many :audit_logs, dependent: :restrict_with_exception

  has_many :species, dependent: :restrict_with_exception
  has_many :game_classes, dependent: :restrict_with_exception
  has_many :backgrounds, dependent: :restrict_with_exception

  enum :xp_policy, { standard: 0, custom: 1, milestone: 2 }, prefix: true
  enum :reward_policy, { fixed_by_level: 0, manual: 1, hybrid: 2 }, prefix: true

  validates :discord_guild_id, presence: true, uniqueness: true
  validates :name, presence: true
  validates :default_timezone, presence: true
  validates :max_character_level, presence: true, numericality: { only_integer: true, greater_than: 0 }
end
