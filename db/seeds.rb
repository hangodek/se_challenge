# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Load exercises from JSON file
require 'json'

exercises_file = File.read(Rails.root.join('db', 'exercises_seed.json'))
exercises_data = JSON.parse(exercises_file)

exercises_data.each do |exercise_data|
  Exercise.find_or_create_by!(title: exercise_data['title']) do |exercise|
    exercise.description = exercise_data['description']
    exercise.questions = exercise_data['questions']
  end
end

puts "Seeded #{Exercise.count} exercises"
