class ItineraryItemsController < ApplicationController
  before_action :require_login
  before_action :set_item, only: [:update, :destroy]

  def create
    day = ItineraryDay.find(params[:itinerary_day_id])
    trip = day.trip

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    spot = Spot.find(params[:spot_id])

    unless spot.trip_id == trip.id
      redirect_to "/trips/#{trip.id}", alert: "That spot is not in this trip."
      return
    end

    next_position = (day.itinerary_items.maximum(:position) || 0) + 1
    ItineraryItem.create!(itinerary_day: day, spot: spot, position: next_position)

    redirect_to "/trips/#{trip.id}", notice: "Added to Day #{day.day_number}."
  rescue ActiveRecord::RecordNotUnique
    redirect_to "/trips/#{trip.id}", alert: "That spot is already on this day."
  end

  def update
    trip = @item.itinerary_day.trip

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    if params[:position].present?
      @item.update!(position: params[:position].to_i)
    end

    redirect_to "/trips/#{trip.id}", notice: "Updated order."
  end

  def destroy
    trip = @item.itinerary_day.trip

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    @item.destroy
    redirect_to "/trips/#{trip.id}", notice: "Removed from itinerary."
  end

  private

  def set_item
    @item = ItineraryItem.find(params[:id])
  end
end
