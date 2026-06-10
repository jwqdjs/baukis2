class Customer::SessionsController < ApplicationController
  def new
    @login_form = CustomerLoginForm.new
  end

  def create
    @login_form = CustomerLoginForm.new(params.require(:customer_login_form).permit(:email, :password))
    customer = CustomerAuthenticator.new(@login_form).authenticate
    if customer
      session[:customer_id] = customer.id
      redirect_to customer_root_path, notice: '登录成功'
    else
      flash.now.alert = '邮箱或密码不正确'
      render :new
    end
  end

  def destroy
    session.delete(:customer_id)
    redirect_to customer_root_path, notice: '已退出登录'
  end
end
