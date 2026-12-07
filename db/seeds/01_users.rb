# Admin
uber = User.first_or_create!(
  email: "user@example.com",
  password: "password",
  password_confirmation: "password",
)
uber.user_permission.update!(
  user: uber,
  admin: true,
  role: :uber,
  active: true,
  notes: {}
)

# Users
if User.all.count == 1
  10.times do
    User.create!(
      email: Faker::Internet.email,
      password: "password",
      password_confirmation: "password"
    )
  end
end

puts "Users: #{User.all.count}"
