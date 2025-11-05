class Bus < ApplicationRecord
  validates :name, :state, :city, :total_seats, :price_cents, presence: true
  validates :total_seats, numericality: { greater_than: 0 }
  before_create :set_available_seats
  has_many :bookings, dependent: :destroy


  def set_available_seats
    self.available_seats = total_seats
  end

  def price
    price_cents.to_f / 100
  end
end
