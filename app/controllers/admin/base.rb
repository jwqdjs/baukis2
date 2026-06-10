class Admin::Base < ApplicationController
  before_action :require_admin_login
  before_action :check_ip_address

  private

  def current_administrator
    @current_administrator ||= Administrator.find_by(id: session[:admin_id])
  end

  def require_admin_login
    unless current_administrator
      redirect_to admin_login_path, alert: '请先以管理员身份登录'
    end
  end

  def check_ip_address
    unless AllowedSource.include?('admin', request.remote_ip)
      render html: '403 Forbidden: 此IP地址不允许访问', status: :forbidden
    end
  end
end
