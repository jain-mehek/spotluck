class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to "/", notice: "Logged in!"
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
