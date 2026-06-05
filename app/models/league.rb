class League < ApplicationRecord
  PLAYERS_PER_BOX = 5

  has_many :rounds
  has_one :current_round, -> { order(number: :desc) }, class_name: 'Round'
end