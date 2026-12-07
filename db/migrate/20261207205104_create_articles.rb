class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.belongs_to :user, null: false, foreign_key: true
      t.string :title, null: false
      t.boolean :edited, default: false, null: false
      t.boolean :published, default: false, null: false

      t.timestamps
    end
  end
end
