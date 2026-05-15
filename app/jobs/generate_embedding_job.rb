class GenerateEmbeddingJob < ApplicationJob
  queue_as :default

  def perform(chunk_id)
    chunk = Chunk.find(chunk_id)
    chunk.update!(embedding: EmbeddingGenerator.new(chunk.content).call)
  end
end
