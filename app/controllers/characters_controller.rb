class CharactersController < ApplicationController
  def index
    render json: community.characters.order(created_at: :asc)
  end

  def show
    render json: community.characters.find(params[:id])
  end

  def create
    user = User.find(params.require(:user_id))
    character = community.characters.create!(
      user_id: user.id,
      name: character_params.fetch(:name),
      species_id: character_params[:species_id],
      background_id: character_params[:background_id],
      current_level: character_params.fetch(:current_level, 1),
      current_xp: character_params.fetch(:current_xp, 0),
      current_gold: character_params.fetch(:current_gold, 0),
      status: character_params.fetch(:status, :draft),
      notes: character_params[:notes]
    )
    render json: character, status: :created
  end

  def update
    character = community.characters.find(params[:id])
    character.update!(character_params)
    render json: character
  end

  def ledger
    character = community.characters.find(params[:character_id])
    render json: character.character_ledgers.order(created_at: :asc)
  end

  def rewards
    character = community.characters.find(params[:character_id])
    render json: character.rewards.order(granted_at: :asc)
  end

  private

  def community
    @community ||= Community.find(params[:community_id])
  end

  def character_params
    params.require(:character).permit(
      :name,
      :species_id,
      :background_id,
      :current_level,
      :current_xp,
      :current_gold,
      :status,
      :notes
    )
  end
end

