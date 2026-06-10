class Staff::SessionsController < ApplicationController
  def new
    @login_form = Staff::LoginForm.new
  end

  def create
    @login_form = Staff::LoginForm.new(
      params.require(:staff_login_form).permit(:email, :password, :remember_me)
    )
    staff_member = Staff::Authenticator.new(@login_form).authenticate
    if staff_member
      if @login_form.remember_me?
        cookies.permanent.signed[:staff_member_id] = staff_member.id
      else
        cookies.delete(:staff_member_id)
        session[:staff_member_id] = staff_member.id
      end
      redirect_to root_url
    else
      flash.now.alert = '邮箱或密码不正确'
      render :new
    end
  end

  def destroy
    cookies.delete(:staff_member_id)
    session.delete(:staff_member_id)
    redirect_to root_url
  end
end
