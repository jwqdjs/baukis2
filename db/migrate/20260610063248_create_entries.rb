class CreateEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :entries do |t|
      t.references :program, null: false, foreign_key: true
      t.references :customer, null: false, foreign_key: true
      t.boolean :approved, null: false, default: false
      t.boolean :canceled, null: false, default: false

      t.timestamps
    end
    add_index :entries, [:program_id, :customer_id], unique: true
  end
end
