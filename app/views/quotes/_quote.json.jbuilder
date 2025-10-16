json.extract! quote, :id, :quote_text, :quote_published_year, :comment_by_owner, :is_public, :user_id, :philosopher_id, :created_at, :updated_at
json.url quote_url(quote, format: :json)
