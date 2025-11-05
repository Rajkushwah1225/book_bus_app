class CreateBuses < ActiveRecord::Migration[8.0]
  def change
    create_table :buses do |t|
      t.string :name
      t.string :state
      t.string :city
      t.integer :total_seats
      t.integer :available_seats
      t.integer :price_cents

      t.timestamps
    end
  end
end
