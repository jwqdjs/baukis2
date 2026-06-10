module Staff
  class Authenticator
    def initialize(login_form)
      @login_form = login_form
    end

    def authenticate
      staff_member = StaffMember.find_by(email: @login_form.email)
      return nil unless staff_member
      return nil unless staff_member.authenticate(@login_form.password)
      staff_member
    end
  end
end
