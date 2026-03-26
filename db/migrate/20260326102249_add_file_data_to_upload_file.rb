class AddFileDataToUploadFile < ActiveRecord::Migration[8.1]
  def change
    add_column :upload_files, :file_data, :text
  end
end
