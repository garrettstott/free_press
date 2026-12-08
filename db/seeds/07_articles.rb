User.all.last(5).each do |user|
  next if user.articles.any?
  user.articles.create(
    title: Faker::Lorem.words(number: rand(4..7)),
    published: true
  )
end

puts "Article: #{Article.all.count}"
