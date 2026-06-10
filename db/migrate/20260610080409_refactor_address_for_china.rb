class RefactorAddressForChina < ActiveRecord::Migration[8.1]
  def change
    rename_column :addresses, :prefecture, :province
    rename_column :addresses, :address1, :district
    rename_column :addresses, :address2, :detail
  end
end
