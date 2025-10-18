class HomeController < ApplicationController
  def index   
    @quotes = Quote.includes(:philosopher, :user, :categories).take(6)
  end  
#this function helps to display 6 quotes in the home page when a user logged in to the system
#the user doesn't need to sign in to see the quotes in the home page
  def uquotes 
    @quotes = Quote.includes(:philosopher, :user, :categories).where(user_id: session[:user_id]) 
  end 
end
