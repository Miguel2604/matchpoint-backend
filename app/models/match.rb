class Match < ApplicationRecord
  belongs_to :user1, class_name: 'User'
  belongs_to :user2, class_name: 'User'

  has_many :messages, dependent: :destroy

  # Get the other user in the match
  def other_user(current_user)
    current_user.id == user1_id ? user2 : user1
  end
end