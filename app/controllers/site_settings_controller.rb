class SiteSettingsController < ApplicationController
  def index
    @settings = SiteSetting.all
  end

  def edit
    @setting = SiteSetting.find(params[:id])
  end

  def update
    @setting = SiteSetting.find(params[:id])
    if @setting.update(setting_params)
      redirect_to edit_site_setting_path, notice: "图片 [#{@setting.label}] 已更新"
    else
      render :edit
    end
  end

  private

  def setting_params
    params.require(:site_setting).permit(:image)
  end
end
