FactoryBot.define do
  factory :procedure do
    description { "MyText" }
    dentist_name { "MyString" }
    appointment { nil }
  end
end
