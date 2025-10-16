class HomeController < ApplicationController
  def index
    @quotes = Quote.includes(:philosopher, :user, :categories).take(6)
  end

  def uquotes 
    @quotes = Quote.includes(:philosopher, :user, :categories).where(user_id: session[:user_id]) 
  end 
end
