class HomeController < ApplicationController
  def index
    render html: HomeIndex.new.call.html_safe
  end
end
