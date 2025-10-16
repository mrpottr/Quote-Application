json.extract! philosopher, :id, :philosopher_first_name, :philosopher_last_name, :philosopher_short_bio, :philosopher_birth_year, :philosopher_death_year, :created_at, :updated_at
json.url philosopher_url(philosopher, format: :json)
