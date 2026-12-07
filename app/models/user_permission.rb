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

class UserPermission < ApplicationRecord
  belongs_to :user

  # default value 0 => none
  enum :role, { basic: 0, uber: 1, manager: 1, editor: 2, contributor: 3 }
end
