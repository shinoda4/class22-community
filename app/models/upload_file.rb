class UploadFile < ApplicationRecord
  include FileUploader::Attachment(:file)
end
