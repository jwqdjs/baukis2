class Staff::PasswordsController < ApplicationController
  before_action :require_login

  def show
    redirect_to edit_staff_password_path
  end

  def edit
    @staff_member = current_staff_member
  end

  def confirm
    @staff_member = current_staff_member
    @staff_member.assign_attributes(password_params)
    if @staff_member.valid?
      render :confirm
    else
      render :edit
    end
  end

  def update
    @staff_member = current_staff_member
    if @staff_member.authenticate(params[:current_password])
      if @staff_member.update(password_params)
        redirect_to root_path, notice: '密码已修改'
      else
        render :edit
      end
    else
      @staff_member.errors.add(:base, '当前密码不正确')
      render :edit
    end
  end

  private

  def password_params
    params.permit(:password, :password_confirmation)
  end
end
