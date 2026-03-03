# == Schema Information
#
# Table name: users
#
#  id              :bigint           not null, primary key
#  email           :string           not null
#  password_digest :string           not null
#  username        :string           not null
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
# Indexes
#
#  index_users_on_email  (email) UNIQUE
#
class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true
  validates :email, presence: true, uniqueness: true

  has_many :created_trips, class_name: "Trip", foreign_key: :created_by_id, dependent: :nullify

  has_many :trip_memberships, dependent: :destroy
  has_many :trips, through: :trip_memberships

  has_many :suggested_spots, class_name: "Spot", foreign_key: :suggested_by_id, dependent: :nullify

  has_many :likes, dependent: :destroy
  has_many :liked_spots, through: :likes, source: :spot

  has_many :spot_comments, dependent: :destroy
end
