class BusesController < ApplicationController
  def index
    @buses = Bus.all.order(:state, :city, :name)
  end

  def show
    @bus = Bus.find(params[:id])
  end
end