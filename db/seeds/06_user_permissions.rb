User.all.each do |user|
  if user.id == 1
    user.user_permission.update!(
      user: user,
      admin: true,
      role: :uber,
      active: true,
      notes: {}
    )
  end
end

puts "UserPermission: #{UserPermission.all.count}"

