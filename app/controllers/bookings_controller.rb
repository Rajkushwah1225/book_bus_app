class BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_bus

  def new
    @booking = @bus.bookings.new
  end

  def create
    @booking = @bus.bookings.new(booking_params.merge(user: current_user))
    if @booking.save
      redirect_to root_path, notice: 'Booking created successfully.'
    else
      flash.now[:alert] = @booking.errors.full_messages.to_sentence
      render :new
    end
  end

  private

  def set_bus
    @bus = Bus.find(params[:bus_id])
  end

  def booking_params
    params.require(:booking).permit(:seats)
  end
end
