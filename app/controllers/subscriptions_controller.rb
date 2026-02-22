class SubscriptionsController < ApplicationController
  def index
    @subscriptions = Subscription.order(payment_date: :asc)
		render json: @subscriptions
  end

  def create
    subscription = Subscription.new(subscription_params)

    if subscription.save
      render json: subscription, status: :created
    else
      render json: subscription.errors, status: :unprocessable_entity
    end
  end

  def update
    subscription = Subscription.find(params[:id])

    if subscription.update(subscription_params)
      render json: subscription
    else
      render json: subscription.errors, status: :unprocessable_entity
    end
  end

  def destroy
    subscription = Subscription.find(params[:id])
    subscription.destroy

    render json: { message: "Assinatura apagada com sucesso!" }, status: :ok
  end

  private

  def subscription_params
    params.require(:subscription).permit(:name, :price, :payment_date, :active)
  end
end
