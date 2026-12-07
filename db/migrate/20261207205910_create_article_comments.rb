class CreateArticleComments < ActiveRecord::Migration[8.1]
  def change
    create_table :article_comments do |t|
      t.belongs_to :user, null: false, foreign_key: true
      t.belongs_to :article, null: false, foreign_key: true
      t.text :content, null: false
      t.boolean :edited, default: false, null: false

      t.timestamps
    end
  end
end
