class Round < ApplicationRecord
  belongs_to :league

  validates :number, presence: true, uniqueness: { scope: :league }
end