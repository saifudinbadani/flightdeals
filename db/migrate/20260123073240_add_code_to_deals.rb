class AddCodeToDeals < ActiveRecord::Migration[8.1]
  def change
    add_column :deals, :code, :string
  end
end
