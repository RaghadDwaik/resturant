class BannersController < ApplicationController
  before_action :set_banner, only: %i[ show edit update publish unpublish ]

  load_and_authorize_resource
  def index
    @banner_search = Banner.ransack(params[:q])
    @banners = @banner_search.result(distinct: true)
  end

  def show
  end

  def new
    @banner = Banner.new
  end

  def edit
  end

  def create
    @banner = Banner.new(banner_params)
    @banner.status = BANNER_STATUS_UNPUBLISHED
    if @banner.save
      redirect_to @banner, notice: "Banner was successfully created."
    else
      render :new
    end
  end

  def update
    if @banner.update(banner_params)
      redirect_to @banner, notice: "Banner was successfully updated."
    else
      render :edit
    end
  end

  def publish
    @banner.update(status: BANNER_STATUS_PUBLISHED)
    redirect_to @banner, notice: "Banner has been published."
  end

  def unpublish
    @banner.update(status: BANNER_STATUS_UNPUBLISHED)
    redirect_to @banner, notice: "Banner has been unpublished."
  end

  private
  def set_banner
    @banner = Banner.find(params[:id])
  end

  def banner_params
    params.require(:banner).permit(:image, :name,:status)
  end
end
