# Admin
User.first_or_create!(
  email: "user@example.com",
  password: "password",
  password_confirmation: "password"
)

# General Users
30.times do
  User.create!(
    email: Faker::Internet.email,
    password: "password",
    password_confirmation: "password"
  )
end
