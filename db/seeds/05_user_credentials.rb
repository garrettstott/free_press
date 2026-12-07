User.all.each do |user|
  next if user.user_credentials.any?
  user.user_credentials.create!(
    verified: false,
    name: Faker::Name.name,
    description: Faker::Lorem.paragraph,
    notes: {}
  )
end

puts "UserCredential: #{UserCredential.all.count}"
