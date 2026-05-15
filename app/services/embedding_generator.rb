class EmbeddingGenerator
  def initialize(text)
    @text = text
  end

  def call
    RubyLLM.embed(@text).vectors
  end
end
