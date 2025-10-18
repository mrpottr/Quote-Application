class QuoteCategory < ApplicationRecord
  belongs_to :category
  belongs_to :quote
  validates :category_id, presence: true
end
#the join table which helps to build the many-to-many relationship with quote and category tables