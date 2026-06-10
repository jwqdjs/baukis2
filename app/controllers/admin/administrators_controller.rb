class Admin::AdministratorsController < Admin::Base
  def index
    @administrators = Administrator.order(:id)
  end

  def show
    @administrator = Administrator.find(params[:id])
  end

  def new
    @administrator = Administrator.new
  end

  def create
    @administrator = Administrator.new(administrator_params)
    if @administrator.save
      redirect_to admin_administrators_path, notice: '管理员已创建'
    else
      render :new
    end
  end

  def edit
    @administrator = Administrator.find(params[:id])
  end

  def update
    @administrator = Administrator.find(params[:id])
    if @administrator.update(administrator_params)
      redirect_to admin_administrators_path, notice: '管理员已更新'
    else
      render :edit
    end
  end

  def destroy
    @administrator = Administrator.find(params[:id])
    @administrator.destroy
    redirect_to admin_administrators_path, notice: '管理员已删除'
  end

  private

  def administrator_params
    params.require(:administrator).permit(
      :email, :password, :password_confirmation,
      :family_name, :given_name
    )
  end
end
