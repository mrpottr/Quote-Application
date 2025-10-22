class User < ApplicationRecord
    has_secure_password  #allow user password to encrypt
    has_many :quotes, dependent: :destroy  #associations with quotes
    validates :first_name, presence: true
    validates :last_name, presence: true  #validations to create user account page (sign up page). it helps to create an account with necessary user information
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  
    validates :password, presence: true, length: { minimum: 6 }, if: :password_required?  
    
    private
    def password_required?
        password.present? || new_record?  
    end
end
