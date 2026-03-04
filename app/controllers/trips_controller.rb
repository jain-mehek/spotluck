class TripsController < ApplicationController
  before_action :require_login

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
    @trip = Trip.find(params[:id])
    @membership = TripMembership.find_by(trip: @trip, user: current_user)
    @memberships = @trip.trip_memberships.includes(:user)
    @membership = TripMembership.find_by(trip: @trip, user: current_user)
    # basic authorization: must be a member
    unless @trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    @memberships = @trip.trip_memberships.includes(:user)
    @spots = @trip.spots.includes(:likes, spot_comments: :user).order(created_at: :desc)
    @itinerary_days = @trip.itinerary_days.includes(itinerary_items: :spot).order(:day_number)
  end

  private

  def trip_params
    params.require(:trip).permit(:trip_name, :place, :start_date, :end_date)
  end
end
