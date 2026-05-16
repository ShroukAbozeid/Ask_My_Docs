class Searcher
  def self.find_nearest_chunks(query)
    Chunk.nearest_neighbors(:embedding, query_embedding, distance: "euclidean")
  end
end
