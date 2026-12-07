User.all.each do |user|
  user.user_settings.update!(
    comment: true,
    contributor: false,
    locked: false,
    notes: {}
  )
end