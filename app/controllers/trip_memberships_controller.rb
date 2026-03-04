class TripMembershipsController < ApplicationController
  before_action :require_login

  def create
    trip = Trip.find(params[:trip_id])

    unless trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    # Only owner can add members (simple + safe)
    current_membership = TripMembership.find_by(trip: trip, user: current_user)
    unless current_membership&.role == "owner"
      redirect_to "/trips/#{trip.id}", alert: "Only the trip owner can add members."
      return
    end

    email = params[:email].to_s.downcase.strip
    user = User.find_by(email: email)

    if user.nil?
      redirect_to "/trips/#{trip.id}", alert: "No user found with that email."
      return
    end

    membership = TripMembership.new(trip: trip, user: user, role: "member")

    if membership.save
      redirect_to "/trips/#{trip.id}", notice: "Added #{user.email} to the trip."
    else
      redirect_to "/trips/#{trip.id}", alert: membership.errors.full_messages.to_sentence
    end
  end

  def destroy
    membership = TripMembership.find(params[:id])
    trip = membership.trip

    current_membership = TripMembership.find_by(trip: trip, user: current_user)
    unless current_membership&.role == "owner"
      redirect_to "/trips/#{trip.id}", alert: "Only the trip owner can remove members."
      return
    end

    # Prevent removing the last owner (simple protection)
    if membership.role == "owner"
      redirect_to "/trips/#{trip.id}", alert: "Cannot remove the owner."
      return
    end

    membership.destroy
    redirect_to "/trips/#{trip.id}", notice: "Member removed."
  end
end
