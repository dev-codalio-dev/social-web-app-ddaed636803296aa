# frozen_string_literal: true

FactoryBot.define do
  factory :follow do
    organization { nil }
    follower { nil }
    followed { nil }
  end
end
