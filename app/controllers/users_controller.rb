class UsersController < ApplicationController
  before_action :set_user, only: %i[ show edit update destroy ]
  before_action :require_login, except: [:new, :create]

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

  def show
  end

  def new
    @user = User.new
  end

  def edit   #enables edit user account function
  end

  def create   #enables create a user account function
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save    #saves the user information once the user created his/her first account
        format.html { redirect_to login_path, notice: "Sign up successful. Please log in." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      # Handle password updates properly
      if user_params[:password].blank?
        # If password is blank, remove it from params to avoid validation errors
        update_params = user_params.except(:password, :password_confirmation)
        if @user.update(update_params)  #updates user information
          format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      else
        # If password is provided, update with all params
        if @user.update(user_params)
          format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end
  end

  def destroy   #enables delete user account function
    @user.destroy!

    respond_to do |format|  #prints message to the UI
      format.html { redirect_to users_path, notice: "User was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def edit_profile  #allows any user to edit his own account
    @user = current_user
    render :edit
  end

  def update_profile
    @user = current_user
    respond_to do |format|
      # Handle password updates properly for profile
      if profile_params[:password].blank?
        # If password is blank, remove it from params to avoid validation errors
        update_params = profile_params.except(:password, :password_confirmation)
        if @user.update(update_params)
          redirect_path = is_administrator? ? admin_path : userhome_path
          format.html { redirect_to redirect_path, notice: "Profile was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      else
        # If password is provided, update with all params
        if @user.update(profile_params)  #password should be provided when user trying to edit his account
          redirect_path = is_administrator? ? admin_path : userhome_path
          format.html { redirect_to redirect_path, notice: "Profile was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end
  end

  private    #go through the database to find out the attributes to delete of the selected user to delete
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      if logged_in? && is_administrator?
        # Admin can edit all fields including other users
        params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation, :is_admin, :account_status)
      else
        # Regular users can only edit basic fields
        params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation, :account_status)
      end
    end

    # Parameters for admin profile editing (excludes admin role changes)
    def profile_params
      params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
    end
end
