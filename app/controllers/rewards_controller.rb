class RewardsController < ApplicationController
  include IdempotentRequest

  def index_for_session
    rewards = session.rewards.includes(:character).order(granted_at: :asc)
    render json: rewards
  end

  def preview
    duration_minutes = params.dig(:preview, :duration_minutes)
    difficulty_multiplier = params.dig(:preview, :difficulty_multiplier)

    rewards = UseCases::PreviewSessionRewards.new(
      session: session,
      duration_minutes: duration_minutes,
      difficulty_multiplier: difficulty_multiplier
    ).call

    render json: {
      game_session_id: session.id,
      policy: session.community.reward_policy,
      rewards: rewards
    }
  end

  def grant
    actor = User.find_by!(discord_user_id: grant_params.fetch(:actor_discord_user_id))

    created = UseCases::GrantSessionRewards.new(
      session: session,
      actor_user: actor,
      rewards_payload: grant_params.fetch(:rewards),
      reason: grant_params[:reason],
      notes: grant_params[:notes]
    ).call

    render json: { created_rewards: created.size }, status: :created
  rescue UseCases::GrantSessionRewards::Error => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  def adjust
    actor = User.find_by!(discord_user_id: adjust_params.fetch(:actor_discord_user_id))
    reward = Reward.find(params[:reward_id])

    updated = UseCases::AdjustReward.new(
      reward: reward,
      actor_user: actor,
      xp_delta: adjust_params.fetch(:xp_delta),
      gold_delta: adjust_params.fetch(:gold_delta),
      reason: adjust_params.fetch(:reason)
    ).call

    render json: updated
  end

  def reverse
    actor = User.find_by!(discord_user_id: reverse_params.fetch(:actor_discord_user_id))
    reward = Reward.find(params[:reward_id])

    updated = UseCases::ReverseReward.new(
      reward: reward,
      actor_user: actor,
      reason: reverse_params.fetch(:reason)
    ).call

    render json: updated
  end

  private

  def community
    @community ||= Community.find(params[:community_id])
  end

  def session
    @session ||= community.game_sessions.find(params[:session_id])
  end

  def grant_params
    params.require(:grant).permit(:actor_discord_user_id, :reason, :notes, rewards: %i[character_id xp_amount gold_amount]).to_h
  end

  def adjust_params
    params.require(:adjust).permit(:actor_discord_user_id, :xp_delta, :gold_delta, :reason)
  end

  def reverse_params
    params.require(:reverse).permit(:actor_discord_user_id, :reason)
  end
end

