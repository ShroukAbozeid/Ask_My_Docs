class TextChunker
  CHUNK_SIZE = 1000
  OVERLAP = 200
  attr_reader :result

  def initialize(text)
    @text = text
  end

  def call
    @result = []
    index = 0
    while index < @text.length
      chunk = @text[index, CHUNK_SIZE]
      result << chunk
      index += (CHUNK_SIZE - OVERLAP)
    end
  end
end
