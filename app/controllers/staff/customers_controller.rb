class Staff::CustomersController < ApplicationController
  before_action :require_login

  def index
    @search_form = Staff::CustomerSearchForm.new
    @customers = Customer.order(:family_name, :given_name)
  end

  def search
    @search_form = Staff::CustomerSearchForm.new(search_params)
    @customers = @search_form.search
    render :index
  end

  def show
    @customer = Customer.find(params[:id])
  end

  def new
    @customer = Customer.new
    @customer.build_home_address
    @customer.build_work_address
  end

  def create
    @customer = Customer.new(customer_params)
    if @customer.save
      redirect_to staff_customer_path(@customer), notice: '客户已创建'
    else
      @customer.build_home_address unless @customer.home_address
      @customer.build_work_address unless @customer.work_address
      render :new
    end
  end

  def edit
    @customer = Customer.find(params[:id])
    @customer.build_home_address unless @customer.home_address
    @customer.build_work_address unless @customer.work_address
  end

  def update
    @customer = Customer.find(params[:id])
    if @customer.update(customer_params)
      redirect_to staff_customer_path(@customer), notice: '客户信息已更新'
    else
      render :edit
    end
  end

  def destroy
    @customer = Customer.find(params[:id])
    @customer.destroy
    redirect_to staff_customers_path, notice: '客户已删除'
  end

  private

  def customer_params
    params.require(:customer).permit(
      :email, :password, :password_confirmation,
      :family_name, :given_name, :birth_date, :gender,
      home_address_attributes: [:id, :postal_code, :province, :city, :district, :detail],
      work_address_attributes: [:id, :postal_code, :province, :city, :district, :detail, :company_name, :department_name]
    )
  end

  def search_params
    params.require(:staff_customer_search_form).permit(
      :birth_year, :birth_month, :birth_mday,
      :gender,
      :address_type, :province, :city
    )
  end
end
