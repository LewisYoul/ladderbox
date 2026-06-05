FactoryBot.define do
  factory :user do
    email_address { |n| "test#{n}@example.com" }
    password_digest { "123" }
  end
end