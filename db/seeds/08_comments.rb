Article.all.each do |article|
  User.all.each do |user|
    article.comments.create!(
      user: user,
      commentable: article,
      content: Faker::Lorem.paragraph
    )
  end
end

Comment.all.each do |comment|
  comment.comments.create!(
    user: User.all.sample,
    commentable: comment,
    content: "Reply -- #{Faker::Lorem.paragraph}"
  )
end

puts "Comments: #{Comment.all.count}"
