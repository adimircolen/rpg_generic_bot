class MembersController < ApplicationController
  def index
    members = community.community_members.includes(:user).order(created_at: :asc)
    render json: members
  end

  def show
    render json: community.community_members.find(params[:id])
  end

  def create
    user = User.find_by!(discord_user_id: member_params.fetch(:discord_user_id))
    member = community.community_members.create!(
      user_id: user.id,
      role: member_params.fetch(:role),
      is_active: member_params.fetch(:is_active, true),
      joined_at: member_params[:joined_at]
    )
    render json: member, status: :created
  end

  def update
    member = community.community_members.find(params[:id])
    member.update!(member_update_params)
    render json: member
  end

  private

  def community
    @community ||= Community.find(params[:community_id])
  end

  def member_params
    params.require(:member).permit(:discord_user_id, :role, :is_active, :joined_at)
  end

  def member_update_params
    params.require(:member).permit(:role, :is_active)
  end
end

