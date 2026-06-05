class League < ApplicationRecord
  PLAYERS_PER_BOX = 5

  has_many :rounds
end