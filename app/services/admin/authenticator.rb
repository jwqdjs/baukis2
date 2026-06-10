module Admin
  class Authenticator
    def initialize(login_form)
      @login_form = login_form
    end

    def authenticate
      admin = Administrator.find_by(email: @login_form.email)
      return nil unless admin
      return nil if admin.suspended?
      return nil unless admin.authenticate(@login_form.password)
      admin
    end
  end
end
