class SpotsController < ApplicationController
  before_action :require_login
  before_action :set_trip, only: [:new, :create]
  before_action :require_membership, only: [:new, :create]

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

  def destroy
    spot = Spot.find(params[:id])
    trip = spot.trip

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    membership = TripMembership.find_by(trip: trip, user: current_user)
    is_owner = membership&.role == "owner"
    is_creator = (spot.suggested_by_id == current_user.id)

    unless is_owner || is_creator
      redirect_to "/trips/#{trip.id}", alert: "Only the spot creator or trip owner can delete a spot."
      return
    end

    spot.destroy
    redirect_to "/trips/#{trip.id}", notice: "Spot removed."
  end

  def edit
    @spot = Spot.find(params[:id])
    @trip = @spot.trip
    require_spot_editor!
  end

  def update
    @spot = Spot.find(params[:id])
    @trip = @spot.trip
    require_spot_editor!

    if @spot.update(spot_update_params)
      redirect_to "/trips/#{@trip.id}", notice: "Spot updated."
    else
      flash.now[:alert] = @spot.errors.full_messages.to_sentence
      render :edit, status: :unprocessable_entity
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

  def require_spot_editor!
    unless @trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    membership = TripMembership.find_by(trip: @trip, user: current_user)
    is_owner = membership&.role == "owner"
    is_creator = (@spot.suggested_by_id == current_user.id)

    unless is_owner || is_creator
      redirect_to "/trips/#{@trip.id}", alert: "Only the spot creator or trip owner can edit this spot."
    end
  end

  def spot_update_params
    params.require(:spot).permit(:category, :note)
  end

end
