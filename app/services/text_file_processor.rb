class TextFileProcessor < FileProcessor
  def process
    # TODO: handle big txt files
    chunk = ::TextChunker.new(File.read(@file_path)).tap(&:call).result
    save_chunk(chunk)
  end
end
