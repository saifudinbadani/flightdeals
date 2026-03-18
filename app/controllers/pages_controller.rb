class PagesController < ApplicationController
  def hello
    render plain: "Hello, Saif!"
  end

  def home
    # No render needed - Rails automatically looks for
    # app/views/pages/home.html.erb
  end
end
