FactoryBot.define do
  factory :round do
    league { create(:league) }
    number { 1 }
  end
end