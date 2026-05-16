class Coordinator
  def initialize(question:)
    @question = question
  end

  def call
    embed_question
    find_chunks
    prepare_prompt
    find_answer
  rescue RubyLLM::Error => e
    Rails.logger.error("LLM Error: #{e.message}")
    "Sorry, I couldn't find an answer to your question."
  end

  private

  attr_reader :question

  def embed_question
    @question_embedding = EmbeddingGenerator.new(@question).call
  end

  def find_chunks
    @chunks = Searcher.find_nearest_chunks(question_embedding)
  end

  def prepare_prompt
    @prompt = <<~PROMPT
      Answer the question using ONLY the context below.
      #{@chunks.map(&:content).join("\n\n")}

      Question: #{question}
    PROMPT
  end


  def find_answer
    response = RubyLLM.chat.ask(@prompt)
    response.content
  end
end
