class Character < ApplicationRecord
  belongs_to :community
  belongs_to :user
  belongs_to :species, optional: true
  belongs_to :background, optional: true

  has_many :character_class_progressions, dependent: :restrict_with_exception
  has_many :session_applications, dependent: :restrict_with_exception
  has_many :session_participants, dependent: :restrict_with_exception
  has_many :rewards, dependent: :restrict_with_exception
  has_many :character_ledgers, dependent: :restrict_with_exception

  enum :status, {
    draft: 0,
    pending_review: 1,
    active: 2,
    inactive: 3,
    dead: 4,
    retired: 5,
    blocked: 6
  }, prefix: true

  validates :name, presence: true
  validates :current_level, numericality: { only_integer: true, greater_than: 0 }
  validates :current_xp, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :current_gold, numericality: { greater_than_or_equal_to: 0 }
end
