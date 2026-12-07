Article.all.each do |article|
  next if article.article_comments.any?
  User.all.each do |user|
    user.article_comments.create!(
      content: Faker::Lorem.sentence,
      edited: false,
      article: article
    )
  end
end

puts "ArticleComment: #{ArticleComment.all.count}"
