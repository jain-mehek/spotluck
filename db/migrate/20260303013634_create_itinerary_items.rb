class CreateItineraryItems < ActiveRecord::Migration[8.0]
  def change
    create_table :itinerary_items do |t|
      t.references :itinerary_day, foreign_key: true
      t.references :spot, foreign_key: true
      t.integer :position

      t.timestamps
    end

    add_index :itinerary_items, [:itinerary_day_id, :spot_id], unique: true
    add_index :itinerary_items, [:itinerary_day_id, :position]
  end
end
