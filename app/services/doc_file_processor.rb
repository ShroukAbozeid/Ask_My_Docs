class DocFileProcessor < FileProcessor
  def process
    overlap_from_previous = ""
    reader.paragraphs.each do |paragraph|
      chunk = ::TextChunker.new(overlap_from_previous + " " + paragraph.text).tap(&:call).result
      next if chunk.empty?

      save_chunk(chunk)
      overlap_from_previous = chunk.last[-::TextChunker::OVERLAP..-1] || ""
    end
  end

   private

  def reader
    @reader ||= Docx::Document.open(@file_path)
  end
end
