RSpec.describe Box do
  describe "validations" do
    describe "number" do
      it "is invalid if there is another box with the same number" do
        round = FactoryBot.create(:round)
        box_1 = Box.create!(number: 1, round:, start_date: 1.week.ago, end_date: Date.today)
        box_2 = Box.create!(number: 2, round:, start_date: 1.week.ago, end_date: Date.today)

        duplicate_box_1 = Box.new(number: 1, round:, start_date: 1.week.ago, end_date: Date.today)

        expect(duplicate_box_1).not_to be_valid
        expect(duplicate_box_1.errors.messages).to eq({ number: ["has already been taken"] })
      end
    end
  end
end