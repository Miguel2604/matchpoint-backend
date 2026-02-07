class Message < ApplicationRecord
  belongs_to :match
  belongs_to :sender, class_name: 'User'

  validates :content, presence: true

  scope :unread, -> { where(read: false) }
  scope :chronological, -> { order(:created_at) }
end