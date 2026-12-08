if Category.all.count < 15
  15.times do
    Category.create!(
      name: Faker::Lorem.word,
      style: Faker::Lorem.word,
      description: Faker::Lorem.sentence
    )
  end
end

puts "Category: #{Category.all.count}"
