class Transactions < ActiveRecord::Migration[7.1]
 def change
  create_table :transactions do |t|
   t.references :account
   t.references :order
   t.decimal :amount
   t.integer :kind
   t.timestamps
  end
 end
end
