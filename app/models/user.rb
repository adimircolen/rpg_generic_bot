class User < ApplicationRecord
  has_many :community_members, dependent: :restrict_with_exception
  has_many :communities, through: :community_members

  has_many :characters, dependent: :restrict_with_exception

  has_many :dm_game_sessions, class_name: "GameSession", foreign_key: :dm_user_id, dependent: :restrict_with_exception

  has_many :session_applications, dependent: :restrict_with_exception
  has_many :session_participants, dependent: :restrict_with_exception

  has_many :granted_rewards, class_name: "Reward", foreign_key: :granted_by_user_id, dependent: :restrict_with_exception
  has_many :created_ledger_entries, class_name: "CharacterLedger", foreign_key: :created_by_user_id, dependent: :restrict_with_exception
  has_many :audit_logs, foreign_key: :actor_user_id, dependent: :restrict_with_exception

  validates :discord_user_id, presence: true, uniqueness: true
end
