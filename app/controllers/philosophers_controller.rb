class PhilosophersController < ApplicationController
  before_action :set_philosopher, only: %i[ show edit update destroy ]

  def index
    @philosophers = Philosopher.all
  end

  def show
  end

  def new  #allows user to create a new philosopher while creating a new quote
    @philosopher = Philosopher.new
  end

  def edit #allows to edit a philosopher 
  end

  def create
    @philosopher = Philosopher.new(philosopher_params)

    respond_to do |format|
      if @philosopher.save  #saves the created philosopher
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully created." }
        format.json { render :show, status: :created, location: @philosopher }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|  #updates the philosopher information
      if @philosopher.update(philosopher_params)
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @philosopher }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @philosopher.destroy!  #allows user to delete a philosopher

    respond_to do |format|
      format.html { redirect_to philosophers_path, notice: "Philosopher was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_philosopher
      @philosopher = Philosopher.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def philosopher_params
      params.expect(philosopher: [ :philosopher_first_name, :philosopher_last_name, :philosopher_short_bio, :philosopher_birth_year, :philosopher_death_year ])
    end
end
