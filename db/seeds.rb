# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding..."
# loop through /db/seeds dir
Dir.glob("#{Rails.root}/db/seeds/*.rb").each do |ruby_file|
  # open file and run the ruby code
  # load Rails.root.join("db/seeds", file)
  puts "Running:  #{ruby_file.split('/').last}"
  File.open(ruby_file, "r") do |file|
    eval(file.read)
    puts "Finished: #{ruby_file.split('/').last}"
    puts "\n"
    puts "-----------------------------------------"
    puts "\n"
  end
end

