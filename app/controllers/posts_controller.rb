class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]


  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end

  def new
    if user_signed_in?
      @post = current_user.posts.build
    else
      redirect_to new_user_session_path, turbo: false, notice: "请登录来创建文章"
    end

  end

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "修改成功！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "文章已删除。"
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [ :title, :content ])
  end

  def authorize_user!
    unless @post.user == current_user || current_user.admin?
      redirect_to posts_path, alert: "你没有权限操作别人的文章！"
    end
  end
end
