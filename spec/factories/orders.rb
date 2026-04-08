FactoryBot.define do
 factory :order do
  user
  amount { 100 }
  status { :created }
 end
end
