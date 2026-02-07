class Like < ApplicationRecord
  belongs_to :liker, class_name: 'User'
  belongs_to :liked, class_name: 'User'

  validates :liker_id, uniqueness: { scope: :liked_id, message: 'already liked this user' }
  validate :cannot_like_self

  private

  def cannot_like_self
    errors.add(:liked_id, "can't like yourself") if liker_id == liked_id
  end
end