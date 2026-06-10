class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :email, null: false
      t.string :family_name, null: false
      t.string :given_name, null: false
      t.string :family_name_kana, null: false
      t.string :given_name_kana, null: false
      t.string :password_digest, null: false
      t.date :birth_date
      t.string :gender

      t.timestamps
    end
    add_index :customers, :email, unique: true
  end
end
