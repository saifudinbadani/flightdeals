class AddAirlineToDeals < ActiveRecord::Migration[8.1]
  def change
    add_reference :deals, :airline, null: true, foreign_key: true
  end
end
