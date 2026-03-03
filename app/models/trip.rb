# == Schema Information
#
# Table name: trips
#
#  id            :bigint           not null, primary key
#  end_date      :date
#  place         :string
#  start_date    :date
#  trip_name     :string           not null
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  created_by_id :bigint           not null
#
# Indexes
#
#  index_trips_on_created_by_id  (created_by_id)
#
# Foreign Keys
#
#  fk_rails_...  (created_by_id => users.id)
#
class Trip < ApplicationRecord
  belongs_to :created_by, class_name: "User"

  has_many :trip_memberships, dependent: :destroy
  has_many :users, through: :trip_memberships

  has_many :spots, dependent: :destroy
  has_many :itinerary_days, dependent: :destroy

  validates :trip_name, presence: true
end
