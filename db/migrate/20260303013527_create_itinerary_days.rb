class CreateItineraryDays < ActiveRecord::Migration[8.0]
  def change
    create_table :itinerary_days do |t|
      t.references :trip, foreign_key: true
      t.integer :day_number
      t.date :date

      t.timestamps
    end

    add_index :itinerary_days, [:trip_id, :day_number], unique: true
  end
end
