class UsersController < ApplicationController
  def create
    user = User.find_or_initialize_by(discord_user_id: user_params.fetch(:discord_user_id))
    user.assign_attributes(user_params.except(:discord_user_id))
    user.save!
    render json: user, status: :created
  end

  def show
    render json: User.find(params[:id])
  end

  private

  def user_params
    params.require(:user).permit(:discord_user_id, :username, :display_name, :email)
  end
end

