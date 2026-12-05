class Dashboard::GeneralController < ApplicationController

  def index
    load_general
  end

  def update
    @site_setting = SiteSetting.current
    unless current_user&.admin?
      redirect_to dashboard_general_path, alert: "Vous n'êtes pas autorisé à modifier ces paramètres."
      return
    end

    if @site_setting.update(site_setting_params)
      redirect_to dashboard_general_path(tab: "pause"), notice: "Pause du site enregistrée."
    else
      load_general
      render :index, status: :unprocessable_entity
    end
  end

  private

  def load_general
    @about_me = AboutMe.new
    @about_mes = AboutMe.all
    @images = Image.all
    @image = Image.new
    @site_setting = SiteSetting.current
  end

  def site_setting_params
    permitted = params.require(:site_setting).permit(:paused, :message, :background)
    permitted.delete(:background) if permitted[:background].blank?
    permitted
  end

end
