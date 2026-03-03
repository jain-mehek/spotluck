class CreateTrips < ActiveRecord::Migration[8.0]
  def change
    create_table :trips do |t|
      t.string :trip_name, null: false
      t.string :place
      t.date :start_date
      t.date :end_date

      # critical: points to users table
      t.references :created_by, null: false, foreign_key: { to_table: :users }, index: true

      t.timestamps
    end
  end
end
