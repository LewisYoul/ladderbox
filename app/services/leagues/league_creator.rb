module Leagues
  class LeagueCreator
    def initialize(league_name)
      @league_name = league_name
    end

    def call
      League.transaction do
        league = League.create!(name: @league_name)
        first_round = Round.create!(league:, number: 1)
        
        all_users = User.all.to_a
        user_slices = all_users.each_slice(League::PLAYERS_PER_BOX).to_a
        user_count = all_users.count
        number_of_boxes = (user_count.to_f / League::PLAYERS_PER_BOX).ceil
        remainder = user_count % League::PLAYERS_PER_BOX
        number_of_boxes_with_one_less = remainder > 0 ? League::PLAYERS_PER_BOX - remainder : 0

        nums = []

        1.upto(number_of_boxes) do |i|
          if i <= number_of_boxes_with_one_less
            nums.push(League::PLAYERS_PER_BOX - 1)
          else
            nums.push(League::PLAYERS_PER_BOX)
          end
        end

        user_slices = nums.reverse.map { |num| all_users.pop(num) }

        user_slices.each_with_index do |user_slice, index|
          Box.create!(
            number: index + 1,
            round: first_round,
            users: user_slice
          )
        end

        league
      end
    end
  end
end