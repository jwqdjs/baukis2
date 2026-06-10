class Customer::PasswordsController < Customer::Base
  before_action :require_customer_login

  def edit
    @customer = current_customer
  end

  def update
    @customer = current_customer
    if @customer.authenticate(params[:current_password])
      if @customer.update(password_params)
        redirect_to customer_root_path, notice: '密码已修改'
      else
        render :edit
      end
    else
      @customer.errors.add(:base, '当前密码不正确')
      render :edit
    end
  end

  private

  def password_params
    params.permit(:password, :password_confirmation)
  end
end
