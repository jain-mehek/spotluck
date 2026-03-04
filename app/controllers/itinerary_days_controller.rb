class ItineraryDaysController < ApplicationController
  before_action :require_login

  def create
    trip = Trip.find(params[:trip_id])

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    next_day_number = (trip.itinerary_days.maximum(:day_number) || 0) + 1
    day = trip.itinerary_days.create!(day_number: next_day_number)

    redirect_to "/trips/#{trip.id}", notice: "Added Day #{day.day_number}."
  end

  def destroy
    day = ItineraryDay.find(params[:id])
    trip = day.trip

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    membership = TripMembership.find_by(trip: trip, user: current_user)
    unless membership&.role == "owner"
      redirect_to "/trips/#{trip.id}", alert: "Only the trip owner can delete itinerary days."
      return
    end

    day.destroy
    redirect_to "/trips/#{trip.id}", notice: "Removed Day #{day.day_number}."
  end

end
