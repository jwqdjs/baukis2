class Customer::TopController < Customer::Base
  before_action :require_customer_login

  def index
  end
end
