class AddNameToAdministrators < ActiveRecord::Migration[8.1]
  def change
    add_column :administrators, :family_name, :string, null: false, default: ''
    add_column :administrators, :given_name, :string, null: false, default: ''
  end
end
