class SessionParticipant < ApplicationRecord
  belongs_to :game_session
  belongs_to :character
  belongs_to :user

  enum :attendance_status, { present: 0, absent: 1, partial: 2, excused: 3 }, prefix: true
end
