# frozen_string_literal: true

class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :commenter, class_name: "User"

  validates :comment_text, presence: true

  rhino_owner :post
  rhino_references [ :post, :commenter ]
end
