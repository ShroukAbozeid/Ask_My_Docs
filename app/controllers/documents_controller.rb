class DocumentsController < ApplicationController
  before_action :set_user
  def index
    @documents = @user.documents
  end

  def new
    @document = @user.documents.build
  end

  def create
    @document = @user.documents.build(document_params)
    if @document.save
      redirect_to documents_path, notice: "Document was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.first
  end

  def document_params
    params.require(:document).permit(:title, :description, :file)
  end
end
