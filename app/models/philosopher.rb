class Philosopher < ApplicationRecord
    has_many :quotes, dependent: :destroy #association to build one-to-many relationship with quotes
    validates :philosopher_first_name, :philosopher_last_name, presence: true  #changed 21/10
    validates :philosopher_birth_year, presence: true
    
    # Handle data conversion for date fields
    before_validation :normalize_dates
    after_find :normalize_dates_after_find
    
    private
    
    def normalize_dates
      # Convert integer birth years to date objects if needed
      if philosopher_birth_year.present?
        if philosopher_birth_year.is_a?(Integer)
          self.philosopher_birth_year = Date.new(philosopher_birth_year, 1, 1)
        elsif philosopher_birth_year.is_a?(String) && philosopher_birth_year.match?(/^\d{4}$/)
          self.philosopher_birth_year = Date.new(philosopher_birth_year.to_i, 1, 1)
        end
      end
      #converts integer death years to date objects if needed
      if philosopher_death_year.present?
        if philosopher_death_year.is_a?(Integer)
          self.philosopher_death_year = Date.new(philosopher_death_year, 1, 1)
        elsif philosopher_death_year.is_a?(String) && philosopher_death_year.match?(/^\d{4}$/)
          self.philosopher_death_year = Date.new(philosopher_death_year.to_i, 1, 1)
        end
      end
    end
    
    def normalize_dates_after_find
      # Ensure dates are properly formatted after loading from database
      if philosopher_birth_year.present? && philosopher_birth_year.is_a?(Integer)
        self.philosopher_birth_year = Date.new(philosopher_birth_year, 1, 1)
      end
      
      if philosopher_death_year.present? && philosopher_death_year.is_a?(Integer)
        self.philosopher_death_year = Date.new(philosopher_death_year, 1, 1)
      end
    end
end
