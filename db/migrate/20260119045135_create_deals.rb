class CreateDeals < ActiveRecord::Migration[8.1]
  def change
    create_table :deals do |t|
      t.string :origin
      t.string :destination
      t.decimal :price
      t.date :departure_date

      t.timestamps
    end
  end
end
