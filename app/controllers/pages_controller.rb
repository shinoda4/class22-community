class PagesController < ApplicationController
  
  def index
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
