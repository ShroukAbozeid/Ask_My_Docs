class PdfFileProcessor < FileProcessor
  def process
    overlap_from_previous = ""
    reader.pages.each do |page|
      chunk = ::TextChunker.new(overlap_from_previous + " " + page.text).tap(&:call).result
      next if chunk.empty?

      overlap_from_previous = page.text[-::TextChunker::OVERLAP..-1] || ""
      save_chunk(chunk)
    end
  end

  private

  def reader
    @reader ||= PDF::Reader.new(@file_path)
  end
end
