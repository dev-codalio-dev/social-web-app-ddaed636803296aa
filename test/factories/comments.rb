# frozen_string_literal: true

FactoryBot.define do
  factory :comment do
    post { nil }
    commenter { nil }
    comment_text { "MyText" }
  end
end
