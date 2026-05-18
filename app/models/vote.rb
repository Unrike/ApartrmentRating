class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :image

  validates :user_id, uniqueness: { scope: :image_id, message: "уже проголосовал за эту картинку" }
  validates :value, inclusion: { in: 1..5 }
end
