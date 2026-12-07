UserProfile.all.each do |profile|
  4.times do
    profile.user_profile_links.create!(
      url: Faker::Internet.url,
      name: Faker::Internet.slug,
      icon: Faker::Internet.url
    )
  end
end
