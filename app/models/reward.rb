class Reward < ApplicationRecord
  belongs_to :community
  belongs_to :game_session
  belongs_to :character
  belongs_to :granted_by_user, class_name: "User"

  has_many :character_ledgers, foreign_key: :related_reward_id, dependent: :restrict_with_exception

  enum :status, { draft: 0, granted: 1, reversed: 2, adjusted: 3 }, prefix: true
end
