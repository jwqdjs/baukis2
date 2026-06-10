class Admin::ProgramsController < Admin::Base
  def index
    @programs = Program.order(:application_start_time)
  end

  def show
    @program = Program.find(params[:id])
  end

  def new
    @program = Program.new
  end

  def create
    @program = Program.new(program_params)
    if @program.save
      redirect_to admin_program_path(@program), notice: '项目已创建'
    else
      render :new
    end
  end

  def edit
    @program = Program.find(params[:id])
  end

  def update
    @program = Program.find(params[:id])
    if @program.update(program_params)
      redirect_to admin_program_path(@program), notice: '项目已更新'
    else
      render :edit
    end
  end

  def destroy
    @program = Program.find(params[:id])
    @program.destroy
    redirect_to admin_programs_path, notice: '项目已删除'
  end

  private

  def program_params
    params.require(:program).permit(
      :title, :description,
      :application_start_time, :application_end_time,
      :min_number_of_participants, :max_number_of_participants,
      :registrant_id
    )
  end
end
