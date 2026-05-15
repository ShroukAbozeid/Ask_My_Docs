class Chunk < ApplicationRecord
  belongs_to :document

  validates :content, presence: true
  validates :document_id, presence: true

  has_neighbors :embedding

  # pgvector handles conversion automatically
  # You can set embedding as an array and pgvector will handle it
  # Example: chunk.embedding = [0.1, 0.2, 0.3]
end
