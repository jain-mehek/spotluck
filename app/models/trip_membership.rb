# == Schema Information
#
# Table name: trip_memberships
#
#  id         :bigint           not null, primary key
#  role       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  trip_id    :bigint
#  user_id    :bigint
#
# Indexes
#
#  index_trip_memberships_on_trip_id              (trip_id)
#  index_trip_memberships_on_trip_id_and_user_id  (trip_id,user_id) UNIQUE
#  index_trip_memberships_on_user_id              (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (trip_id => trips.id)
#  fk_rails_...  (user_id => users.id)
#
class TripMembership < ApplicationRecord
  belongs_to :trip
  belongs_to :user

  validates :user_id, uniqueness: { scope: :trip_id }
end
