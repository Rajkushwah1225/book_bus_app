class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :bus

  validates :seats, numericality: { greater_than: 0 }
  validate :enough_seats

  after_create :decrement_bus_seats
  after_destroy :increment_bus_seats

  private

  def enough_seats
    if bus.available_seats < seats
      errors.add(:seats, "not available")
    end
  end

  def decrement_bus_seats
    bus.update!(available_seats: bus.available_seats - seats)
  end

  def increment_bus_seats
    bus.update!(available_seats: bus.available_seats + seats)
  end
end
