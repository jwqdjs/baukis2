class Admin::SessionsController < ApplicationController
  def new
    @login_form = Admin::LoginForm.new
  end

  def create
    @login_form = Admin::LoginForm.new(params.require(:admin_login_form).permit(:email, :password))
    admin = Admin::Authenticator.new(@login_form).authenticate
    if admin
      session[:admin_id] = admin.id
      redirect_to admin_root_url
    else
      flash.now.alert = '邮箱或密码不正确'
      render :new
    end
  end

  def destroy
    session.delete(:admin_id)
    redirect_to admin_root_url
  end
end
