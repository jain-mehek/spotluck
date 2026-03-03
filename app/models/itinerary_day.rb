# == Schema Information
#
# Table name: itinerary_days
#
#  id         :bigint           not null, primary key
#  date       :date
#  day_number :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  trip_id    :bigint
#
# Indexes
#
#  index_itinerary_days_on_trip_id                 (trip_id)
#  index_itinerary_days_on_trip_id_and_day_number  (trip_id,day_number) UNIQUE
#
# Foreign Keys
#
#  fk_rails_...  (trip_id => trips.id)
#
class ItineraryDay < ApplicationRecord
  belongs_to :trip
  has_many :itinerary_items, dependent: :destroy

  validates :day_number, presence: true, uniqueness: { scope: :trip_id }
end
