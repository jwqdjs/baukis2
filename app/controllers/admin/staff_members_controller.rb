class Admin::StaffMembersController < Admin::Base
  def index
    @staff_members = StaffMember.all.map { |s| StaffMemberPresenter.new(s) }
  end

  def show
    @staff_member = StaffMember.find(params[:id])
  end

  def new
    @staff_member = StaffMember.new
  end

  def create
    @staff_member = StaffMember.new(staff_member_params)
    if @staff_member.save
      redirect_to admin_staff_members_path, notice: '职员账号已创建'
    else
      render :new
    end
  end

  def edit
    @staff_member = StaffMember.find(params[:id])
  end

  def update
    @staff_member = StaffMember.find(params[:id])
    if @staff_member.update(staff_member_params)
      redirect_to admin_staff_members_path, notice: '职员账号已更新'
    else
      render :edit
    end
  end

  def destroy
    @staff_member = StaffMember.find(params[:id])
    @staff_member.destroy
    redirect_to admin_staff_members_path
  end

  private

  def staff_member_params
    params.require(:staff_member).permit(
      :email, :family_name, :given_name,
      :password, :password_confirmation,
      :start_date, :end_date, :suspended
    )
  end
end
