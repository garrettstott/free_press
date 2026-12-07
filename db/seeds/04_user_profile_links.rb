UserProfile.all.each do |profile|
  if profile.user_profile_links.count == 0
    4.times do
      profile.user_profile_links.create!(
        url: Faker::Internet.url,
        name: Faker::Internet.slug,
        icon: Faker::Internet.url
      )
    end
  end
end

puts "UserProfileLink: #{UserProfileLink.all.count}"
