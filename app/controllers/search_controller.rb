class SearchController < ApplicationController
  def index
    category_query = params[:category_query] 
      if category_query.present? 
        @quotes = Quote.joins(:categories, :philosopher, :user)
                      .includes(:categories, :philosopher, :user)
                      .where("categories.category_name LIKE ?", "%#{category_query}%")
                      .distinct 
    end 
  end
end
