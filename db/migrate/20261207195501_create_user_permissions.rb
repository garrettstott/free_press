class CreateUserPermissions < ActiveRecord::Migration[8.1]
  def change
    create_table :user_permissions do |t|
      t.belongs_to :user, null: false, foreign_key: true
      t.boolean :admin, default: false, null: false
      t.integer :role, default: 0, null: false
      t.boolean :active, default: false, null: false
      t.json :notes

      t.timestamps
    end
  end
end
