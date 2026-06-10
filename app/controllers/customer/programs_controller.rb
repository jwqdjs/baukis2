class Customer::ProgramsController < Customer::Base
  before_action :require_customer_login, only: [:show]

  def index
    @programs = Program.order(:application_start_time)
  end

  def show
    @program = Program.find(params[:id])
  end
end
