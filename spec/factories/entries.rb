FactoryBot.define do
  factory :entry do
    program { nil }
    customer { nil }
    approved { false }
    canceled { false }
  end
end
