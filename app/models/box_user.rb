class BoxUser < ApplicationRecord
  belongs_to :user
  belongs_to :box

  validates :user_id, uniqueness: { scope: :box_id }
end