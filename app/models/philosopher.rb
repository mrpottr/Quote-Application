class Philosopher < ApplicationRecord
    has_many :quotes, dependent: :destroy #association to build one-to-many relationship with quotes
end
