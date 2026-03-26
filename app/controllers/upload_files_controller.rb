class UploadFilesController < ApplicationController
  def index
    @upload_files = UploadFile.all
  end

  def new
    @file = UploadFile.new
  end

  def create
    UploadFile.create(file_params)
  end

  private

  def file_params
    params.require(:upload_file).permit(:file)
  end

end
