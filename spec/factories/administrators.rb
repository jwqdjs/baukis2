FactoryBot.define do
  factory :administrator do
    email { "MyString" }
    hashed_password { "MyString" }
    suspended { false }
  end
end
