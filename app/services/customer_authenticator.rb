class CustomerAuthenticator
  def initialize(login_form)
    @login_form = login_form
  end

  def authenticate
    customer = Customer.find_by(email: @login_form.email)
    return nil unless customer
    return nil unless customer.authenticate(@login_form.password)
    customer
  end
end
