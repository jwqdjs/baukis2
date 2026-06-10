class StaffMemberPresenter < ModelPresenter
  def full_name
    "#{object.family_name} #{object.given_name}"
  end

  def status_label
    object.suspended? ? '停用' : '启用'
  end
end
