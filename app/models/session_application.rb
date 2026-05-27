class SessionApplication < ApplicationRecord
  belongs_to :game_session
  belongs_to :character
  belongs_to :user

  enum :status, {
    interested: 0,
    invited: 1,
    confirmed: 2,
    waitlisted: 3,
    declined: 4,
    cancelled: 5,
    removed: 6
  }, prefix: true
end
