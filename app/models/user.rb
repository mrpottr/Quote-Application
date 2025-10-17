class User < ApplicationRecord
    has_secure_password
    has_many :quotes, dependent: :destroy
    validates :first_name, presence: true
    validates :last_name, presence: true
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  # Ensures valid email
    validates :password, presence: true, length: { minimum: 6 }, if: :password_required?  # Custom for new/changes
  
    private
    def password_required?
        password.present? || new_record?  # Require on create/update if changed
    end
end
