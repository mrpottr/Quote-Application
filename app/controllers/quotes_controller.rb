class QuotesController < ApplicationController
  before_action :set_quote, only: %i[ show edit update destroy ]
  before_action :require_login, except: [:index, :show]
  before_action :authorize_edit, only: %i[edit update destroy] 
  before_action :restrict_admin_creation, only: %i[new create]
  # GET /quotes or /quotes.json
  def index
    #@quotes = Quote.all //not this one
    #@quotes = current_user.quotes //uncomment this if i want (13/10)
    if is_administrator?
      @quotes = Quote.all
    else
      @quotes = current_user.quotes
    end    
  end

  # GET /quotes/1 or /quotes/1.json
  def show
  end

  # GET /quotes/new
  def new
    @quote = Quote.new
    4.times { @quote.quote_categories.build }
  end

  # GET /quotes/1/edit
  def edit #added 13/10
    #begin
     # @quote = Quote.find(params[:id])
    #rescue ActiveRecord::RecordNotFound
     # flash[:error] = "Quote not found."
     # redirect_to quotes_path
     # return
    #end

    @quote.quote_categories.build if @quote.quote_categories.empty?  #enables the edit functionality of the quote
  end

  # POST /quotes or /quotes.json
  def create  #enables the create function to create a new quote
    @quote = Quote.new(quote_params)
    
    # Ensure philosopher_birth_year is properly formatted
    if @quote.philosopher && @quote.philosopher.philosopher_birth_year.present?
      begin
        # Convert to Date if it's a string
        if @quote.philosopher.philosopher_birth_year.is_a?(String)
          @quote.philosopher.philosopher_birth_year = Date.parse(@quote.philosopher.philosopher_birth_year)
        end
      rescue ArgumentError
        @quote.philosopher.errors.add(:philosopher_birth_year, "must be a valid date")
      end
    end

    respond_to do |format|
      if @quote.save
        format.html { redirect_to @quote, notice: "Quote was successfully created." } #prints message after creating the quote
        format.json { render :show, status: :created, location: @quote }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quotes/1 or /quotes/1.json
  def update  #enables the function to edit the quote
    respond_to do |format|
      if @quote.update(quote_params)
        format.html { redirect_to @quote, notice: "Quote was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quotes/1 or /quotes/1.json
  def destroy   #enables the function to delete a quote
    @quote.destroy!

    respond_to do |format|
      format.html { redirect_to quotes_path, notice: "Quote was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_quote
      @quote = Quote.find(params[:id])
      #@quote = Quote.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def quote_params
      params.require(:quote).permit(:quote_text, :quote_published_year, :comment_by_owner, :is_public, :user_id, philosopher_attributes: [:id, :philosopher_first_name, :philosopher_last_name, :philosopher_short_bio, :philosopher_birth_year, :philosopher_death_year], quote_categories_attributes: [:id, :quote_id, :category_id, :_destroy])
    end

    #added on (13/10)
    def authorize_edit  #prints an error message and links user to the login path if user didn't sign in first
      unless logged_in?
        flash[:error] = "You must be logged in to access this section."
        redirect_to login_path
        return
      end
      unless is_administrator? || @quote.user == current_user
        flash[:error] = "You are not authorized to edit this quote."
        redirect_to quotes_path
      end
    end

    def restrict_admin_creation  #prints an error message and links the admin to the quotes path as the admin can't create new quotes
      if is_administrator?
        flash[:error] = "Admins cannot create quotes."
        redirect_to quotes_path
      end
    end

    def require_login  #if the user logged in to a page that requires to sign in first before sign in to the system, this will prints error message while links user to the login path
      unless logged_in?
        flash[:error] = "You must be logged in to access this section."
        redirect_to login_path
      end
    end
end



