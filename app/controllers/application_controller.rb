class ApplicationController < ActionController::Base
  include ErrorHandler

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_staff_member, :current_administrator, :current_customer

  private

  def current_staff_member
    if staff_member_id = cookies.signed[:staff_member_id] || session[:staff_member_id]
      @current_staff_member ||= StaffMember.find_by(id: staff_member_id)
    end
  end

  def current_administrator
    @current_administrator ||= Administrator.find_by(id: session[:admin_id])
  end

  def current_customer
    @current_customer ||= Customer.find_by(id: session[:customer_id])
  end

  def require_login
    unless current_staff_member
      redirect_to new_staff_session_path, alert: '请先登录'
    end
  end
end
