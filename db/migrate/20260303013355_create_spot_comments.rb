class CreateSpotComments < ActiveRecord::Migration[8.0]
  def change
    create_table :spot_comments do |t|
      t.references :spot, foreign_key: true
      t.references :user, foreign_key: true
      t.text :body, null: false

      t.timestamps
    end
  end
end
