class TripsController < ApplicationController
  before_action :require_login
  before_action :set_trip, only: [:show, :edit, :update, :destroy]
  before_action :require_member, only: [:show]
  before_action :require_owner, only: [:edit, :update, :destroy]

  def index
    @trips = current_user.trips.order(created_at: :desc)
  end

  def new
    @trip = Trip.new
  end

  def create
    @trip = Trip.new(trip_params)
    @trip.created_by = current_user

    if @trip.save
      TripMembership.create!(trip: @trip, user: current_user, role: "owner")
      redirect_to "/trips/#{@trip.id}", notice: "Trip created!"
    else
      flash.now[:alert] = @trip.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @membership   = TripMembership.find_by(trip: @trip, user: current_user)
    @memberships  = @trip.trip_memberships.includes(:user)
    @spots        = @trip.spots.includes(:likes, spot_comments: :user).order(created_at: :desc)
    @itinerary_days = @trip.itinerary_days.includes(itinerary_items: :spot).order(:day_number)
  end

  def edit
    # @trip already set
  end

  def update
    if @trip.update(trip_params)
      redirect_to "/trips/#{@trip.id}", notice: "Trip updated!"
    else
      flash.now[:alert] = @trip.errors.full_messages.to_sentence
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @trip.destroy
    redirect_to "/trips", notice: "Trip deleted."
  end

  private

  def set_trip
    @trip = Trip.find(params[:id])
  end

  def require_member
    unless @trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
    end
  end

  def require_owner
    m = TripMembership.find_by(trip: @trip, user: current_user)
    unless m&.role == "owner"
      redirect_to "/trips/#{@trip.id}", alert: "Only the trip owner can do that."
    end
  end

  def trip_params
    params.require(:trip).permit(:trip_name, :place, :start_date, :end_date)
  end
end
