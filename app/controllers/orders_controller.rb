class OrdersController < ApplicationController
  before_action :set_order, only: [ :complete, :cancel ]

  def create
    order=current_user.orders.create!(order_params.merge(status: :created))
    render json: order
  end

  def complete
    OrderProcessor.new(@order).complete!
    render json: @order
  end

  def cancel
    OrderProcessor.new(@order).cancel!
    render json: @order
  end

  private
  def set_order
    @order=current_user.orders.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:amount)
  end
end
