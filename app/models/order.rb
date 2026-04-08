class Order < ApplicationRecord
  belongs_to :user
  has_many :transactions
  enum status: { created: 0, successful: 1, canceled: 2 }
end
