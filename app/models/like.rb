# == Schema Information
#
# Table name: likes
#
#  id         :bigint           not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  spot_id    :bigint
#  user_id    :bigint
#
# Indexes
#
#  index_likes_on_spot_id              (spot_id)
#  index_likes_on_user_id              (user_id)
#  index_likes_on_user_id_and_spot_id  (user_id,spot_id) UNIQUE
#
# Foreign Keys
#
#  fk_rails_...  (spot_id => spots.id)
#  fk_rails_...  (user_id => users.id)
#
class Like < ApplicationRecord
  belongs_to :user
  belongs_to :spot

  validates :user_id, uniqueness: { scope: :spot_id }
end
