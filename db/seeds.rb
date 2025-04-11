user = User.find_or_create_by!(email: "test@example.com") do |u|
  u.password = "password"
  u.role = 0
end

project = Project.find_or_create_by!(name: "Test Project", user: user)
project.update!(description: "A sample project for testing.")

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
