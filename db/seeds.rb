User.create!(email: 'admin@example.com', password: 'password', role: 1)
User.create!(email: 'user@example.com', password: 'password', role: 0)

Bus.create!(name: 'Indore Express', state: 'Madhya Pradesh', city: 'Indore', total_seats: 40, price_cents: 150000)
Bus.create!(name: 'Mumbai Fast', state: 'Maharashtra', city: 'Mumbai', total_seats: 50, price_cents: 200000)
