class Box < ApplicationRecord
  belongs_to :round
  has_many :box_users
  has_many :users, through: :box_users

  validates :number, uniqueness: { scope: :round_id }
end