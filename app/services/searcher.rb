class Searcher
  def self.vector_search(query)
    query_embedding = EmbeddingGenerator.new(query).call
    Chunk.nearest_neighbors(:embedding, query_embedding, distance: "euclidean")
  end
end
