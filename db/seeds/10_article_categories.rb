Article.all.each do |article|
  next if article.categories.any?
  article.categories << Category.all.sample(5)
end

puts "ArticleCategory: #{ArticleCategory.all.count}"
