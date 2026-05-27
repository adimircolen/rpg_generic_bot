class SessionParticipantsController < ApplicationController
  def index
    render json: session.session_participants.order(created_at: :asc)
  end

  def create
    participant = session.session_participants.create!(
      character_id: participant_params.fetch(:character_id),
      user_id: participant_params.fetch(:user_id),
      attendance_status: participant_params.fetch(:attendance_status, :present),
      joined_at: participant_params[:joined_at],
      left_at: participant_params[:left_at],
      notes: participant_params[:notes]
    )
    render json: participant, status: :created
  end

  private

  def community
    @community ||= Community.find(params[:community_id])
  end

  def session
    @session ||= community.game_sessions.find(params[:session_id])
  end

  def participant_params
    params.require(:participant).permit(:character_id, :user_id, :attendance_status, :joined_at, :left_at, :notes)
  end
end

