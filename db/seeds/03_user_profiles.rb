User.all.each do |user|
  next if user.user_profile.present?
  user.user_profile.create!(
    bio: Faker::Lorem.paragraph
  )
end
