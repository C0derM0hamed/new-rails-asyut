# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

PostEditor.destroy_all
Post.destroy_all
User.destroy_all

creator = User.create!(
  full_name: "Mohamed Mostafa",
  email: "creator@example.com"
)

editor = User.create!(
  full_name: "Ahmed Ali",
  email: "editor@example.com"
)

post = Post.create!(
  title: "Rails Associations",
  body: "Sample post for lab four",
  creator: creator
)

PostEditor.create!(
  post: post,
  user: editor
)