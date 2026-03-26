# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
SiteSetting.find_or_create_by!(key: 'home_hero') do |s|
  s.label = "首页顶部大图 (建议尺寸: 1920x600)"
end

SiteSetting.find_or_create_by!(key: 'about_banner') do |s|
  s.label = "关于我们页面 Banner (建议尺寸: 1200x400)"
end

SiteSetting.find_or_create_by!(key: 'contact_qr') do |s|
  s.label = "联系方式二维码"
end