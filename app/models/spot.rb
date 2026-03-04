# == Schema Information
#
# Table name: spots
#
#  id              :bigint           not null, primary key
#  address         :string
#  category        :string
#  lat             :decimal(10, 6)
#  lng             :decimal(10, 6)
#  note            :text
#  spot_name       :string           not null
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  google_place_id :string           not null
#  suggested_by_id :bigint           not null
#  trip_id         :bigint           not null
#
# Indexes
#
#  index_spots_on_suggested_by_id              (suggested_by_id)
#  index_spots_on_trip_id                      (trip_id)
#  index_spots_on_trip_id_and_category         (trip_id,category)
#  index_spots_on_trip_id_and_google_place_id  (trip_id,google_place_id) UNIQUE
#
# Foreign Keys
#
#  fk_rails_...  (suggested_by_id => users.id)
#  fk_rails_...  (trip_id => trips.id)
#
class Spot < ApplicationRecord
  belongs_to :trip
  belongs_to :suggested_by, class_name: "User"

  has_many :likes, dependent: :destroy
  has_many :liked_by_users, through: :likes, source: :user

  has_many :spot_comments, dependent: :destroy
  has_many :itinerary_items, dependent: :destroy

  validates :spot_name, presence: true
  validates :google_place_id, presence: true

  validates :lat, presence: true
  validates :lng, presence: true
end
