# frozen_string_literal: true

class Like < ApplicationRecord
  belongs_to :post
  belongs_to :liker, class_name: "User"

  validates :liker_id, uniqueness: { scope: :post_id, message: "has already liked this post" }

  rhino_owner :post
  rhino_references [ :post, :liker ]
end
