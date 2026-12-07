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

require 'rails_helper'

RSpec.describe UserPermission, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
