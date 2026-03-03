# == Schema Information
#
# Table name: spot_comments
#
#  id         :bigint           not null, primary key
#  body       :text             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  spot_id    :bigint
#  user_id    :bigint
#
# Indexes
#
#  index_spot_comments_on_spot_id  (spot_id)
#  index_spot_comments_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (spot_id => spots.id)
#  fk_rails_...  (user_id => users.id)
#
class SpotComment < ApplicationRecord
  belongs_to :spot
  belongs_to :user
  validates :body, presence: true
end
