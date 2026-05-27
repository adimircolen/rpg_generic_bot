class GameSession < ApplicationRecord
  belongs_to :community
  belongs_to :dm_user, class_name: "User"

  has_many :session_applications, dependent: :restrict_with_exception
  has_many :session_participants, dependent: :restrict_with_exception
  has_many :rewards, dependent: :restrict_with_exception

  enum :status, {
    draft: 0,
    published: 1,
    recruiting: 2,
    confirmed: 3,
    in_progress: 4,
    completed: 5,
    cancelled: 6,
    archived: 7
  }, prefix: true

  enum :reward_status, { not_defined: 0, draft: 1, granted: 2, cancelled: 3 }, prefix: true

  validates :title, presence: true
  validates :max_players, numericality: { only_integer: true, greater_than: 0 }
end
