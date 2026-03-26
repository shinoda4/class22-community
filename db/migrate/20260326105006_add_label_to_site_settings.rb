class AddLabelToSiteSettings < ActiveRecord::Migration[8.1]
  def change
    add_column :site_settings, :label, :string
  end
end
