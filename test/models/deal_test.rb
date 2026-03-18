require "test_helper"

class DealTest < ActiveSupport::TestCase
  test "should not save deal with negative price" do
  deal = Deal.new(
    origin: "NYC",
    destination: "LAX",
    price: -100,  # Invalid!
    departure_date: Date.tomorrow
  )
  assert_not deal.save, "Saved deal with negative price"
  end

  test "should not save deal with same origin and destination" do
  deal = Deal.new(
    origin: "NYC",
    destination: "NYC",
    price: 100,  # Invalid!
    departure_date: Date.tomorrow
  )
  assert_not deal.save, "Saved deal with same origin and destination"
  end

  test "should generate deal code on create" do
  deal = Deal.create(
    origin: "JFK",
    destination: "LAX",
    price: 299,
    departure_date: Date.new(2026, 3, 15)
  )
  assert_equal "JFK-LAX-20260315", deal.code
  end

  test "cheap scope returns deals under 300" do
  # Create test data
  cheap = Deal.create!(origin: "NYC", destination: "LAX", price: 199, departure_date: Date.tomorrow)
  expensive = Deal.create!(origin: "SFO", destination: "ORD", price: 599, departure_date: Date.tomorrow)

  # Test the scope
  assert_includes Deal.cheap, cheap
  assert_not_includes Deal.cheap, expensive
  end

  test "from_city scope filters by origin" do
  # Create deals from different cities
  nyc = Deal.create!(origin: "NYC", destination: "LAX", price: 199, departure_date: Date.tomorrow)
  sfo = Deal.create!(origin: "SFO", destination: "ORD", price: 599, departure_date: Date.tomorrow)

  # Test the scope - NYC scope should only include NYC deals
  assert_includes Deal.from_city("NYC"), nyc
  assert_not_includes Deal.from_city("NYC"), sfo
  end
end
