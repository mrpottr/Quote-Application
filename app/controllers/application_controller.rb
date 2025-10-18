class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
    #helper_method :current_user, :logged_in?, :is_administrator?
    helper_method :current_user, :logged_in?, :is_administrator?
    def current_user 
        @current_user ||= User.find_by(id: session[:user_id]) 
    end 
    def logged_in? 
        !current_user.nil? 
    end
    def is_administrator? 
        session[:is_admin] 
    end
    #the helper method figures out whether the user who trying to log in to the system is previously registered user or not
private
    def require_login 
        unless logged_in? 
        flash[:error] = "You are not permitted to access this resource" 
        redirect_to login_path 
        end
    end
end
 #This method links a non-registered user to the login path and provides an error message 
