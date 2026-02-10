class User < ApplicationRecord
  has_secure_password

  enum :gender, { male: 0, female: 1 }
  enum :sexual_orientation, { straight: 0, gay: 1, bisexual: 2, other: 3 }
  enum :gender_interest, { interested_in_male: 0, interested_in_female: 1, interested_in_both: 2 }
  enum :role, { user: 0, admin: 1 }

  has_many :photos, dependent: :destroy

  has_many :given_likes, class_name: "Like", foreign_key: "liker_id", dependent: :destroy

  has_many :received_likes, class_name: "Like", foreign_key: "liked_id", dependent: :destroy

  has_many :matches_as_user1, class_name: "Match", foreign_key: "user1_id", dependent: :destroy

  has_many :matches_as_user2, class_name: "Match", foreign_key: "user2_id", dependent: :destroy

  has_many :sent_messages, class_name: "Message", foreign_key: "sender_id", dependent: :destroy

  has_many :passes, dependent: :destroy
  has_many :received_passes, class_name: "Pass", foreign_key: "passed_user_id", dependent: :destroy
  has_many :passed_users, through: :passes, source: :passed_user

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :mobile, uniqueness: true, allow_blank: true
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
  validates :first_name, :last_name, presence: true
  validates :birthdate, presence: true
  validate :must_be_18_or_older

  def full_name
    "#{first_name} #{last_name}"
  end

  def age
    return nil unless birthdate
    ((Time.current - birthdate.to_time) / 1.year.seconds).floor
  end

  def all_matches
    Match.where("user1_id = ? OR user2_id = ?", id, id)
  end

  private

  def must_be_18_or_older
    if birthdate.present? && birthdate > 18.years.ago.to_date
      errors.add(:birthdate, "You must be at least 18 years old")
    end
  end
end
