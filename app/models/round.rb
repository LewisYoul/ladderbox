class Round < ApplicationRecord
  belongs_to :league
  has_many :boxes

  validates :number, presence: true, uniqueness: { scope: :league }
end