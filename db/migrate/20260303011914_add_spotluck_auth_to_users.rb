class AddSpotluckAuthToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :username, :string unless column_exists?(:users, :username)
    add_column :users, :email, :string unless column_exists?(:users, :email)
    add_column :users, :password_digest, :string unless column_exists?(:users, :password_digest)

    change_column_null :users, :username, false if column_exists?(:users, :username)
    change_column_null :users, :email, false if column_exists?(:users, :email)
    change_column_null :users, :password_digest, false if column_exists?(:users, :password_digest)

    add_index :users, :email, unique: true unless index_exists?(:users, :email, unique: true)
  end
end
