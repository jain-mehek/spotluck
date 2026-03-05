class SessionsController < ApplicationController
  def new
    redirect_to "/trips" and return if current_user
  end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to "/trips", notice: "Logged in!"
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to "/", notice: "Logged out!"
  end
end
