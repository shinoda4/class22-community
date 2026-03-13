class Post < ApplicationRecord
  belongs_to :user, optional: true
  has_rich_text :content

  def author_name
    user.present? ? user.username : "匿名用户 (Anonymous)"
  end
end
