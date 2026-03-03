class CreateSpots < ActiveRecord::Migration[8.0]
  def change
    create_table :spots do |t|
      t.references :trip, null: false, foreign_key: true
      t.references :suggested_by, null: false, foreign_key: { to_table: :users }, index: true

      t.string :spot_name, null: false
      t.string :address
      t.decimal :lat, precision: 10, scale: 6
      t.decimal :lng, precision: 10, scale: 6
      t.string :google_place_id, null: false
      t.string :category
      t.text :note

      t.timestamps
    end

    add_index :spots, [:trip_id, :category]
    # choose ONE (unique is nice to prevent duplicates per trip):
    # add_index :spots, [:trip_id, :google_place_id]
    add_index :spots, [:trip_id, :google_place_id], unique: true
  end
end
