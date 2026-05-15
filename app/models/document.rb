class Document < ApplicationRecord
  belongs_to :user
  has_many :chunks, dependent: :destroy
  has_one_attached :file

  validates :title, presence: true, length: { minimum: 3 }
  validates :file, presence: true, attached: true, content_type: { in: %w[application/pdf text/plain text/markdown], message: "must be PDF, TXT, or MD" }

  # Allowed file types for uploads
  ALLOWED_FILE_TYPES = %w[application/pdf text/plain text/markdown].freeze
end
