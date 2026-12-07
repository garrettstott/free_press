User.all.each do |user|
  next if user.user_settings.present?
  user.user_settings.create!(
    comment: true,
    contributor: false,
    locked: false,
    notes: {}
  )
end