RSpec.describe BoxUser do
  describe "validations" do
    it "only permits one per user/box combination" do
      user = User.create!(email_address: 'test@example.com', password_digest: '123')
      league = League.create!(name: 'Test')
      round = Round.create!(league:, number: 1)
      box = Box.create!(number: 1, round:, start_date: 1.week.ago, end_date: Date.today)
      existing_user_box = BoxUser.create!(user:, box:)

      new_user_box = BoxUser.new(user:, box:)

      expect(new_user_box).not_to be_valid
      expect(new_user_box.errors.messages).to eq({ user_id: ["has already been taken"] })
    end
  end
end