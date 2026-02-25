class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :club

  enum :role, { member: 0, admin: 1 }

  validates :user_id, uniqueness: { scope: :club_id }
end
