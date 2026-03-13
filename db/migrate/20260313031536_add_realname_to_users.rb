class AddRealnameToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :realname, :string
    add_index :users, :realname, unique: true
  end
end
