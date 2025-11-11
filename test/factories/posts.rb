# frozen_string_literal: true

FactoryBot.define do
  factory :post do
    organization { nil }
    author { nil }
    content_text { "MyText" }
  end
end
