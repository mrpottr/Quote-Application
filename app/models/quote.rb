class Quote < ApplicationRecord
  belongs_to :user
  belongs_to :philosopher
  has_many :quote_categories, dependent: :destroy
  has_many :categories, through: :quote_categories
  accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true
  accepts_nested_attributes_for :philosopher, allow_destroy: true
  #changed tdy 21/10
  validates :quote_text, presence: true
  
  # Handle data conversion for date fields
  before_validation :normalize_published_year
  after_find :normalize_published_year_after_find
  
  private
  
  def normalize_published_year
    # Convert integer year to Date object if needed
    if quote_published_year.present?
      if quote_published_year.is_a?(Integer)
        self.quote_published_year = Date.new(quote_published_year, 1, 1)
      elsif quote_published_year.is_a?(String) && quote_published_year.match?(/^\d{4}$/)
        self.quote_published_year = Date.new(quote_published_year.to_i, 1, 1)
      end
    end
  end
  
  def normalize_published_year_after_find
    # Ensure date is properly formatted after loading from database
    if quote_published_year.present? && quote_published_year.is_a?(Integer)
      self.quote_published_year = Date.new(quote_published_year, 1, 1)
    end
  end

end
#associations with all other models as one-to-many or many-to-many. these functions helps to all other CRUD operations in quote