class SpotCommentsController < ApplicationController
  before_action :require_login
  before_action :set_spot, only: [:create]
  before_action :set_comment, only: [:destroy]

  def create
    unless @spot.trip.users.exists?(id: current_user.id)
      redirect_to "/trips", alert: "You do not have access to that trip."
      return
    end

    comment = SpotComment.new(
      spot: @spot,
      user: current_user,
      body: params[:body]
    )

    if comment.save
      redirect_back fallback_location: "/trips/#{@spot.trip_id}", notice: "Comment added."
    else
      redirect_back fallback_location: "/trips/#{@spot.trip_id}", alert: comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    # Only allow comment author to delete (simple rule)
    if @comment.user_id != current_user.id
      redirect_back fallback_location: "/trips/#{@comment.spot.trip_id}", alert: "Not allowed."
      return
    end

    trip_id = @comment.spot.trip_id
    @comment.destroy
    redirect_back fallback_location: "/trips/#{trip_id}", notice: "Comment deleted."
  end

  private

  def set_spot
    @spot = Spot.find(params[:spot_id])
  end

  def set_comment
    @comment = SpotComment.find(params[:id])
  end
end
