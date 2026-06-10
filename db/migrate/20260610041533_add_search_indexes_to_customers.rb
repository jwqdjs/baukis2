class AddSearchIndexesToCustomers < ActiveRecord::Migration[8.1]
  def change
    add_column :customers, :birth_year, :integer
    add_column :customers, :birth_month, :integer
    add_column :customers, :birth_mday, :integer

    add_index :customers, :birth_year
    add_index :customers, :birth_month
    add_index :customers, :birth_mday
    add_index :customers, :given_name_kana
    add_index :customers, [ :birth_year, :family_name_kana, :given_name_kana ], name: "index_customers_on_birth_year_and_furigana"
    add_index :addresses, [ :type, :prefecture, :city ]
    add_index :addresses, :city
  end
end
