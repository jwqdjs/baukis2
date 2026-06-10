class RemoveKanaFromStaffMembersAndCustomers < ActiveRecord::Migration[8.1]
  def change
    remove_index :customers, name: "index_customers_on_birth_year_and_furigana", if_exists: true
    remove_index :customers, :given_name_kana, if_exists: true

    remove_column :staff_members, :family_name_kana, :string
    remove_column :staff_members, :given_name_kana, :string
    remove_column :customers, :family_name_kana, :string
    remove_column :customers, :given_name_kana, :string
  end
end
