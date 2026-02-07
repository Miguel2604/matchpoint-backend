class Photo < ApplicationRecord
  belongs_to :user

  validates :url, presence: true
  validates :position, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  scope :primary, -> { where(is_primary: true) }
  scope :ordered, -> { order(:position) }
end