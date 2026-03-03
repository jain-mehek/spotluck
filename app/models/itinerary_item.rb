# == Schema Information
#
# Table name: itinerary_items
#
#  id               :bigint           not null, primary key
#  position         :integer
#  created_at       :datetime         not null
#  updated_at       :datetime         not null
#  itinerary_day_id :bigint
#  spot_id          :bigint
#
# Indexes
#
#  index_itinerary_items_on_itinerary_day_id               (itinerary_day_id)
#  index_itinerary_items_on_itinerary_day_id_and_position  (itinerary_day_id,position)
#  index_itinerary_items_on_itinerary_day_id_and_spot_id   (itinerary_day_id,spot_id) UNIQUE
#  index_itinerary_items_on_spot_id                        (spot_id)
#
# Foreign Keys
#
#  fk_rails_...  (itinerary_day_id => itinerary_days.id)
#  fk_rails_...  (spot_id => spots.id)
#
class ItineraryItem < ApplicationRecord
  belongs_to :itinerary_day
  belongs_to :spot

  validates :spot_id, uniqueness: { scope: :itinerary_day_id }
  validates :position, presence: true
end
