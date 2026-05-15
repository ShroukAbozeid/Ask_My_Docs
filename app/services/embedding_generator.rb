class EmbeddingGenerator
  def initialize(text)
    @text = text
  end

  def call
    response = client.embeddings(
      parameters: {
        model: "text-embedding-ada-002",
        input: @text
      }
    )

    response.dig("data", 0, "embedding")
  end

  private
  def client
    @client ||= ::OpenAI::Client.new(access_token: ENV.fetch("OPENAI_API_KEY"))
  end
end
