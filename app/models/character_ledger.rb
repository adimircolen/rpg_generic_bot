class CharacterLedger < ApplicationRecord
  belongs_to :character
  belongs_to :community
  belongs_to :related_session, class_name: "GameSession", optional: true
  belongs_to :related_reward, class_name: "Reward", optional: true
  belongs_to :created_by_user, class_name: "User"

  enum :event_type, {
    xp_granted: 0,
    gold_granted: 1,
    level_up: 2,
    reward_adjusted: 3,
    reward_reversed: 4,
    manual_adjustment: 5
  }, prefix: true
end
