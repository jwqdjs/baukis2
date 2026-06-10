FactoryBot.define do
  factory :program do
    registrant_id { 1 }
    title { "MyString" }
    description { "MyText" }
    application_start_time { "2026-06-10 14:32:42" }
    application_end_time { "2026-06-10 14:32:42" }
    min_number_of_participants { 1 }
    max_number_of_participants { 1 }
  end
end
