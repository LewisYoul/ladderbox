RSpec.describe Leagues::LeagueCreator do
  it 'creates a new league with the given name' do
    league = Leagues::LeagueCreator.new('New League').call

    expect(league.name).to eq('New League')
  end

  it 'creates the first round of the league' do
    league = Leagues::LeagueCreator.new('New League').call
    
    expect(league.rounds.count).to eq(1)
    
    round = league.rounds.first
    
    expect(round.number).to eq(1)
  end
  
  context "the number of players divides by the players per box without remainder" do
    it "divides the players between the boxes evenly" do
      FactoryBot.create_list(:user, 25)
      
      league = Leagues::LeagueCreator.new('New League').call
      round = league.rounds.first

      expect(round.boxes.count).to eq(5)
      expect(round.boxes.map { |box| box.users.count }.uniq).to eq([5])
    end

    it "divides the players between the boxes evenly when there are five less" do
      FactoryBot.create_list(:user, 20)
      
      league = Leagues::LeagueCreator.new('New League').call
      round = league.rounds.first

      expect(round.boxes.count).to eq(4)
      expect(round.boxes.map { |box| box.users.count }.uniq).to eq([5])
    end
  end

  context "the number of players divides by the players per box with a remainder" do
    it "divides the players between the boxes evenly when there would be two boxes with different numbers" do
      FactoryBot.create_list(:user, 23)
      
      league = Leagues::LeagueCreator.new('New League').call
      round = league.rounds.first

      expect(round.boxes.count).to eq(5)
      expect(round.boxes.map { |box| box.users.count }).to eq([5, 5, 5, 4, 4])
    end

    it "divides the players between the boxes evenly when there would be any number of boxes with different numbers" do
      FactoryBot.create_list(:user, 22)
      
      league = Leagues::LeagueCreator.new('New League').call
      round = league.rounds.first

      expect(round.boxes.count).to eq(5)
      expect(round.boxes.map { |box| box.users.count }).to eq([5, 5, 4, 4, 4])
    end
  end
end