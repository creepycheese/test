class Orders < ActiveRecord::Migration[7.1]
 def change
  create_table :orders do |t|
   t.references :user
   t.decimal :amount
   t.integer :status
   t.timestamps
  end
 end
end
