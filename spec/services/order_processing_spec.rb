require 'rails_helper'

RSpec.describe OrderProcessing do
 let(:user) { FactoryBot.create(:user) }
 let!(:account) { FactoryBot.create(:account, user: user, balance: 500) }
 let(:order) { FactoryBot.create(:order, user: user, amount: 100) }

 it 'completes order' do
  described_class.new(order).complete!
  expect(order.reload).to be_successful
  expect(account.reload.balance).to eq(400)
 end
end
