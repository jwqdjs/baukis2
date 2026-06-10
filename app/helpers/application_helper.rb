module ApplicationHelper
  def nav_link_style
    'color: #ddd; text-decoration: none; margin: 0 10px; font-size: 14px;'
  end

  def current_user_name
    if current_staff_member
      "#{current_staff_member.family_name} #{current_staff_member.given_name}"
    elsif current_administrator
      "#{current_administrator.family_name} #{current_administrator.given_name}"
    elsif current_customer
      "#{current_customer.family_name} #{current_customer.given_name}"
    end
  end

  def current_user_role
    if current_staff_member then '职员'
    elsif current_administrator then '管理员'
    elsif current_customer then '客户'
    end
  end
end
