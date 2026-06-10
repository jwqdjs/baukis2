class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.string :type, null: false
      t.references :customer, null: false, foreign_key: true
      t.string :postal_code, null: false
      t.string :prefecture, null: false
      t.string :city, null: false
      t.string :address1, null: false
      t.string :address2
      t.string :company_name
      t.string :department_name

      t.timestamps
    end
    add_index :addresses, :type
  end
end
