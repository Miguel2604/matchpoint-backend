class Pass < ApplicationRecord
  belongs_to :user
  belongs_to :passed_user, class_name: "User"

  validates :user_id, uniqueness: { scope: :passed_user_id, message: "already passed this user" }
  validate :cannot_pass_self

  private

  def cannot_pass_self
    errors.add(:passed_user_id, "can't pass yourself") if user_id == passed_user_id
  end
end
