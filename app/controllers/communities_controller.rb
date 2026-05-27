class CommunitiesController < ApplicationController
  def create
    community = Community.create!(community_params)
    render json: community, status: :created
  end

  def show
    render json: Community.find(params[:id])
  end

  def update
    community = Community.find(params[:id])
    community.update!(community_params)
    render json: community
  end

  def by_discord_guild
    render json: Community.find_by!(discord_guild_id: params[:discord_guild_id])
  end

  private

  def community_params
    params.require(:community).permit(
      :discord_guild_id,
      :name,
      :default_timezone,
      :max_character_level,
      :xp_policy,
      :reward_policy,
      :is_active
    )
  end
end

