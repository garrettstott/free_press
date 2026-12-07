# == Schema Information
#
# Table name: article_comments
#
#  id         :integer          not null, primary key
#  user_id    :integer          not null
#  article_id :integer          not null
#  content    :text(65535)      not null
#  edited     :boolean          default(FALSE), not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_article_comments_on_article_id  (article_id)
#  index_article_comments_on_user_id     (user_id)
#

FactoryBot.define do
  factory :article_comment do
    user { nil }
    article { nil }
    content { "MyText" }
    edited { false }
  end
end
