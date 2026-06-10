class Customer::EntriesController < Customer::Base
  before_action :require_customer_login

  def create
    program = Program.find(params[:program_id])

    if program.application_start_time && Time.current < program.application_start_time
      redirect_to customer_program_path(program), alert: '报名尚未开始'
      return
    end

    if program.application_end_time && Time.current > program.application_end_time
      redirect_to customer_program_path(program), alert: '报名已截止'
      return
    end

    entry = program.entries.find_by(customer: current_customer)
    if entry
      redirect_to customer_program_path(program), alert: '已报名此项目'
    else
      program.entries.create!(customer: current_customer)
      redirect_to customer_program_path(program), notice: '报名成功'
    end
  end
end
