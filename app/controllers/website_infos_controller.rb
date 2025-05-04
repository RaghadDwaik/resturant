class WebsiteInfosController < ApplicationController
  before_action :set_website_info, only: %i[ show edit update destroy ]
  load_and_authorize_resource
  def index
    @website_infos = WebsiteInfo.all
  end

  def show
  end

  def new
    @website_info = WebsiteInfo.new
  end

  def edit
  end

  def create
    @website_info = WebsiteInfo.new(website_info_params)

    respond_to do |format|
      if @website_info.save
        format.html { redirect_to @website_info, notice: "Website info was successfully created." }
        format.json { render :show, status: :created, location: @website_info }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @website_info.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @website_info.update(website_info_params)
        format.html { redirect_to @website_info, notice: "Website info was successfully updated." }
        format.json { render :show, status: :ok, location: @website_info }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @website_info.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @website_info.destroy!

    respond_to do |format|
      format.html { redirect_to website_infos_path, status: :see_other, notice: "Website info was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def about_us
    @website_info = WebsiteInfo.where(website_info_type: 'aboutus')
  end
  
  def contact_us
    @website_info = WebsiteInfo.where(website_info_type: 'contactus')
  end
  

  private
    def set_website_info
      @website_info = WebsiteInfo.find(params[:id])
    end

    def website_info_params
      params.require(:website_info).permit(:title_en,:title_ar, :description_ar,:description_en,:website_info_type, :image)
    end
end
