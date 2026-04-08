class OrderProcessing
  def initialize(order)
    @order = order
    @account = order.user.account
  end

  def complete!
    raise "Invalid status" unless @order.created?
    ActiveRecord::Base.transaction do
      @account.lock!
      raise "Insufficient funds" if @account.balance < @order.amount
      Transaction.create!(account: @account, order: @order, amount: @order.amount, kind: :debit)
      @account.update!(balance: @account.balance - @order.amount)
      @order.update!(status: :successful)
    end
  end

  def cancel!
    raise "Invalid status" unless @order.successful?
    ActiveRecord::Base.transaction do
      @account.lock!
      Transaction.create!(account: @account, order: @order, amount: @order.amount, kind: :credit)
      @account.update!(balance: @account.balance + @order.amount)
      @order.update!(status: :canceled)
    end
  end
end
