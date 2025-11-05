require 'rails_helper'

RSpec.feature 'Booking flow', type: :feature do
  let!(:bus) { Bus.create!(name: 'Express', state: 'Madhya Pradesh', city: 'Indore', total_seats: 40, price_cents: 5000) }
  let(:user_email) { 'user@example.com' }
  let(:user_password) { 'password' }

  before do
    User.create!(email: user_email, password: user_password)
  end
 
  scenario 'user signs in and books seats' do
    visit new_user_session_path
    fill_in 'Email', with: user_email
    fill_in 'Password', with: user_password
    click_button 'Log in'

    visit bus_path(bus)
    click_link 'Book' if page.has_link?('Book')

    fill_in 'Seats', with: 2
    click_button 'Create Booking'

    expect(page).to have_content('Booking created successfully')
    bus.reload
    expect(bus.available_seats).to eq 38
  end
end