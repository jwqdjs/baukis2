class Customer::Base < ApplicationController
  helper_method :current_customer

  private

  def current_customer
    @current_customer ||= Customer.find_by(id: session[:customer_id])
  end

  def require_customer_login
    unless current_customer
      redirect_to customer_login_path, alert: '请先登录'
    end
  end
end
