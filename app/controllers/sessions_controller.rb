class SessionsController < ApplicationController
    def new 
    end
    def create    #creates a new session after login to the system
        user = User.find_by(email: params[:email]) 
        if user && user.authenticate(params[:password]) && user.account_status == "Active" 
            session[:user_id] = user.id 
            session[:first_name] = user.first_name 
            session[:is_admin] = user.is_admin  #verifying information
            if session[:is_admin] 
                redirect_to admin_path, notice: "You have received the root privileges!" 
            else 
                redirect_to userhome_path, notice: "Logged in successfully!" 
            end   #prints respective messages
        else 
            flash.now[:error] = "Invalid email or password. Please try again." 
            render 'new' 
        end 
    end  
    def destroy 
        session[:user_id] = nil  #allows user to logout from the system once user clicked on logout button
        redirect_to root_path, notice: "Logged out successfully!" 
    end 
end
#the create functiona bove figures out whether the person that trying to log in to the system is a current user, is he/she an admin of the system
#and is his/her account is active or not. if the user account is banned or suspeneded, the system wont let the user to log in. and if the user isn't a
#registered user, it pops up an error message as invalid email or password. otherwise, prints a message as logged in successfully