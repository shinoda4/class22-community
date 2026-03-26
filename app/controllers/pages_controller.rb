class PagesController < ApplicationController
  
  def index
    @setting = SiteSetting.find_by!(key: "home_hero")
    respond_to do |format|
      format.html
      format.md { render markdown: "hello world" }
    end
  end

  def home
  end

  def welcome
  end

  def class_info

  end
end
