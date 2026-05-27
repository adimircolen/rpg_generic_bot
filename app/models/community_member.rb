class CommunityMember < ApplicationRecord
  belongs_to :community
  belongs_to :user

  enum :role, { player: 0, dm: 1, moderator: 2, admin: 3 }, prefix: true

  validates :role, presence: true
end
