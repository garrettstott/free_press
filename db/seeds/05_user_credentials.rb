User.all.each do |user|
  user.user_credentials.create!(
    verified: false,
    name: Faker::Name.name,
    description: Faker::Lorem.paragraph,
    notes: {}
  )
end
