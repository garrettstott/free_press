# == Schema Information
#
# Table name: user_permissions
#
#  id         :integer          not null, primary key
#  user_id    :integer          not null
#  admin      :boolean          default(FALSE), not null
#  role       :integer          default(0), not null
#  active     :boolean          default(FALSE), not null
#  notes      :json
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_user_permissions_on_user_id  (user_id)
#

FactoryBot.define do
  factory :user_permission do
    user { nil }
    admin { false }
    role { 1 }
    active { false }
    notes { "" }
  end
end
