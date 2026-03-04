class LikesController < ApplicationController
  before_action :require_login
  before_action :set_spot
  before_action :require_trip_membership

  def create
    Like.find_or_create_by!(user: current_user, spot: @spot)
    redirect_back fallback_location: "/trips/#{@spot.trip_id}", notice: "Liked!"
  end

  def destroy
    like = Like.find_by(user: current_user, spot: @spot)
    like&.destroy
    redirect_back fallback_location: "/trips/#{@spot.trip_id}", notice: "Unliked!"
  end

  private

  def set_spot
    @spot = Spot.find(params[:spot_id])
  end

  def require_trip_membership
    unless @spot.trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
    end
  end
end
