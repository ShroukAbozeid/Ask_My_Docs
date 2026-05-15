class FileProcessor
  def initialize(document)
    @file_path = ActiveStorage::Blob.service.path_for(document.file.key)
    @document = document
  end


  def process
    if @document.file.content_type == "application/pdf"
      PdfFileProcessor.new(@document).process
    elsif [ "text/plain", "text/markdown" ].include?(@document.file.content_type)
      TextFileProcessor.new(@document).process
    elsif [ "application/vnd.openxmlformats-officedocument.wordprocessingml.document", "application/msword" ].include?(@document.file.content_type)
      DocFileProcessor.new(@document).process
    else
      raise "Unsupported file type: #{@document.file.content_type}"
    end
  end

  def save_chunk(chunk)
    record = @document.chunks.create(content: chunk)
    GenerateEmbeddingJob.perform_later(record.id)
  end
end
