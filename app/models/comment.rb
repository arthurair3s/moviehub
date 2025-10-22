class Comment < ApplicationRecord
  belongs_to :movie
  belongs_to :user, optional: true

  validates :content, presence: true, length: { minimum: 3, maximum: 500 }

  scope :recent, -> { order(created_at: :desc) }
end
