class Image < ApplicationRecord
  has_one_attached :file
  has_many :votes, dependent: :destroy

  def average_rating
    votes.average(:value)&.round(2) || 0
  end

  def votes_count
    votes.count
  end
end
