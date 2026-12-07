User.all.each do |user|
  user.user_profile.update!(
    bio: Faker::Lorem.paragraph
  )
end

puts "UserProfile: #{UserProfile.all.count}"
