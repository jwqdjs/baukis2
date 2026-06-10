class CreateStaffEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :staff_events do |t|
      t.references :staff_member, null: false, foreign_key: true
      t.string :type, null: false
      t.datetime :occurred_at, null: false

      t.timestamps
    end
    add_index :staff_events, :type
  end
end
