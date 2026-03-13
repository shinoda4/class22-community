class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin!

  def index
    @pending_users = User.where(approved: false).order(created_at: :desc)
    @approved_users = User.where(approved: true).order(created_at: :desc)
  end

  def approve
    user = User.find(params[:id])
    user.update!(approved: true)
    redirect_to users_path, notice: "#{user.email} 已审核通过！"
  end

  def disapprove
    user = User.find(params[:id])
    user.update!(approved: false)
    redirect_to users_path, alert: "#{user.email} 的权限已撤销。"
  end

  private

  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "只有管理员可以进行此操作。"
    end
  end
end
