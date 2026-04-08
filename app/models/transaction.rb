class Transaction < ApplicationRecord
  belongs_to :account
  belongs_to :order
  enum kind: { debit: 0, credit: 1 }
end
