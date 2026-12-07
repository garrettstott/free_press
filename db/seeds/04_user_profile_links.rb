UserProfile.all.each do |profile|
  profile.user_profile_links.create!(
    url: Faker::Internet.url,
    name: Faker::Internet.slug,
    icon: Faker::Internet.url
  )
end
