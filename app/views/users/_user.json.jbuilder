json.extract! user, :id, :nam, :age, :user_role, :created_at, :updated_at
json.url user_url(user, format: :json)
