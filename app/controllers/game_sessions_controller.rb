class GameSessionsController < ApplicationController
  def index
    render json: community.game_sessions.order(scheduled_start_at: :asc)
  end

  def show
    render json: community.game_sessions.find(params[:id])
  end

  def create
    dm_user = User.find_by!(discord_user_id: session_params.fetch(:dm_discord_user_id))

    session = community.game_sessions.create!(
      title: session_params.fetch(:title),
      code: session_params[:code],
      description: session_params[:description],
      dm_user_id: dm_user.id,
      scheduled_start_at: session_params[:scheduled_start_at],
      scheduled_end_at: session_params[:scheduled_end_at],
      min_level: session_params[:min_level],
      max_level: session_params[:max_level],
      min_players: session_params[:min_players],
      max_players: session_params.fetch(:max_players),
      status: :draft,
      reward_status: :not_defined,
      location: session_params[:location]
    )

    render json: session, status: :created
  end

  def update
    session = community.game_sessions.find(params[:id])
    session.update!(session_params.except(:dm_discord_user_id))
    render json: session
  end

  def publish
    session = community.game_sessions.find(params[:id])
    session.update!(status: :published)
    render json: session
  end

  def start
    session = community.game_sessions.find(params[:id])
    session.update!(status: :in_progress, actual_start_at: Time.current)
    render json: session
  end

  def complete
    session = community.game_sessions.find(params[:id])
    session.update!(status: :completed, actual_end_at: Time.current)
    render json: session
  end

  def cancel
    session = community.game_sessions.find(params[:id])
    session.update!(status: :cancelled, reward_status: :cancelled)
    render json: session
  end

  private

  def community
    @community ||= Community.find(params[:community_id])
  end

  def session_params
    params.require(:session).permit(
      :title,
      :code,
      :description,
      :dm_discord_user_id,
      :scheduled_start_at,
      :scheduled_end_at,
      :min_level,
      :max_level,
      :min_players,
      :max_players,
      :location
    )
  end
end

