# app/models/comment.rb
class Comment < ApplicationRecord
  belongs_to :movie
  belongs_to :user, optional: true

  validates :content, presence: true, length: { maximum: 1000 }
  validates :anonymous_name, presence: true, if: -> { user.nil? }
  validates :anonymous_name, length: { maximum: 50 }, allow_blank: true

  scope :recent, -> { order(created_at: :desc) }

  def author_name
    user&.display_name || anonymous_name || "Anônimo"
  end

  def anonymous?
    user.nil?
  end
end
