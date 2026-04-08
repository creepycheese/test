require 'rails_helper'

RSpec.describe "Orders", type: :request do
 let(:user) { FactoryBot.create(:user) }
 let!(:account) { FactoryBot.create(:account, user: user, balance: 500) }

 before do
  allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)
 end

 it 'creates order' do
  post "/orders", params: { order: { amount: 100 } }
  expect(response).to have_http_status(:success)
 end
end
