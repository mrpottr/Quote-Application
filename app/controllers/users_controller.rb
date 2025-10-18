class UsersController < ApplicationController
  before_action :set_user, only: %i[ show edit update destroy ]
  before_action :require_login, except: [:new, :create]

  # GET /users or /users.json
  def index    #this function links the user who logged in to the system to the respective paths after figuring out is the user an admin or not
    #@users = User.all
    if logged_in? && is_administrator?
      @users = User.all
    elsif logged_in? && !is_administrator?
      redirect_to userhome_path
    else
      flash[:error] = "You are not authorised to access this resource"   #prints an error message 
      redirect_to login_path   
    end
  end

  # GET /users/1 or /users/1.json
  def show
  end

  # GET /users/new
  def new
    @user = User.new
  end

  # GET /users/1/edit
  def edit   #enables edit user account function
  end

  # POST /users or /users.json
  def create   #enables create a user account function
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save    #saves the user information once the user created his/her first account
        #format.html { redirect_to @user, notice: "User was successfully created." }
        format.html { redirect_to login_path, notice: "Sign up successful. Please log in." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy   #enables delete user account function
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, notice: "User was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private    #go through the database to find out the attributes to delete of the selected user to delete
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      
      params.require(:user).permit(:first_name, :last_name, :email, :password_digest, :is_admin, :account_status)
    end
end
