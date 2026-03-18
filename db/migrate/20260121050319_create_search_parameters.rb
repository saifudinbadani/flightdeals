class CreateSearchParameters < ActiveRecord::Migration[8.1]
  def change
    create_table :search_parameters do |t|
      t.string :origin
      t.string :destination
      t.date :departure_date
      t.date :return_date
      t.integer :passengers
      t.string :cabin_class

      t.timestamps
    end
  end
end
