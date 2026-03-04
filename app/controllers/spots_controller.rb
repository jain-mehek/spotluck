class SpotsController < ApplicationController
  before_action :require_login
  before_action :set_trip
  before_action :require_membership

  def new
    @spot = Spot.new
  end

  def create
    @spot = Spot.new(spot_params)
    @spot.trip = @trip
    @spot.suggested_by = current_user

    if @spot.save
      redirect_to "/trips/#{@trip.id}", notice: "Spot saved!"
    else
      flash.now[:alert] = @spot.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_trip
    @trip = Trip.find(params[:trip_id])
  end

  def require_membership
    unless @trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
    end
  end

  def spot_params
    params.require(:spot).permit(:spot_name, :address, :lat, :lng, :google_place_id, :category, :note)
  end
end
