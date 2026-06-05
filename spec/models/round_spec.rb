RSpec.describe Round do
  describe "validations" do
    describe "number" do
      it "isn't valid when there is no number" do
        league = League.create!(name: 'League')
        round = Round.new(league: league, number: nil)

        expect(round).not_to be_valid
        expect(round.errors.messages).to eq({ number: ["can't be blank"] })
      end

      it "must be unique for each league" do
        league = League.create!(name: 'League')
        round_1 = Round.create!(league: league, number: 1)
        round_2 = Round.new(league: league, number: 1)

        expect(round_2).not_to be_valid
        expect(round_2.errors.messages).to eq({ number: ["has already been taken"] })
      end
    end
  end
end