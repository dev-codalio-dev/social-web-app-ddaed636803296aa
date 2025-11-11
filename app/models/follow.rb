# frozen_string_literal: true

class Follow < ApplicationRecord
  belongs_to :organization
  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  validates :follower_id, uniqueness: { scope: :followed_id, message: "can only follow a user once" }
  validate :cannot_follow_self

  def cannot_follow_self
    if follower_id == followed_id
      errors.add(:follower_id, "cannot follow yourself")
    end
  end

  rhino_owner :organization
  rhino_references [ :organization, :follower, :followed ]
end
