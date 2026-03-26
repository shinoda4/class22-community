class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin!, except: [:show, :edit, :update]

  def index
    @pending_users = User.where(approved: false).order(created_at: :desc)
    @approved_users = User.where(approved: true).order(created_at: :desc)
  end

  def show
    @user = User.find(params[:id])
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "修改成功！"
    else
      render :edit, status: :unprocessable_entity
    end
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
  def user_params
    params.expect(user: [ :username ])
  end
  def ensure_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "只有管理员可以进行此操作。"
    end
  end
end
