User.all.last(5).each do |user|
  user.user_setting.update!(
    comment: true,
    contributor: true,
    locked: false,
    notes: {}
  )
end

puts "UserSetting: #{UserSetting.all.count}"
