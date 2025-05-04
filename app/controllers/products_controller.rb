class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show edit update destroy published unpublished]
  before_action :query_search, only: [ :products ]
  before_action :get_categories, only: [:index, :menu, :products]
  load_and_authorize_resource

  def index
    @products = Product.where(status: PRODUCT_STATUS_PUBLISHED).limit(8)
    @banners = Banner.where(status: BANNER_STATUS_PUBLISHED)
  end

  def show
  end

  def new
    @product = Product.new
  end

  def edit
  end

  def create
    @product = Product.new(product_params)
    respond_to do |format|
      if @product.save
        format.html { redirect_to @product, notice: "Product was successfully created." }
        format.json { render :show, status: :created, location: @product }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @product.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @product.update(product_params)
        format.html { redirect_to @product, notice: "Product was successfully updated." }
        format.json { render :show, status: :ok, location: @product }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @product.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @product.destroy!

    respond_to do |format|
      format.html { redirect_to products_path, status: :see_other, notice: "Product was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def published
    if @product.update(status: PRODUCT_STATUS_PUBLISHED)
      flash[:notice] = "Updated to published"
    else
        flash[:alert] = "Faild to Update. #{@product.errors.full_messages.join(", ")}"
    end
    redirect_to @product
  end

  def unpublished
    if @product.update(status: PRODUCT_STATUS_UNPUBLISHED)
      flash[:notice] = "Updated to UnPublished"
    else
      flash[:alert] = "Faild to update. #{@product.errors.full_messages.join(", ")}"
    end
    redirect_to @product
  end

  def menu
    if params[:category_id].present?
      @products = Product.where(category_id: params[:category_id]).published
    else
      @products = Product.published
    end
  end

  def search
    @products = @q.result(distinct: true)
  end

  def products
    if params[:category_id].present?
      @products = @q.result.where(category_id: params[:category_id])
    else
      @products = @q.result(distinct: true)
    end
  end

  def managing
  end

  private
  def set_product
    @product = Product.find(params[:id])
  end


  def product_params
    params.require(:product).permit(
      :name_ar, :name_en, :ingredients_en, :ingredients_ar, :image, :estimated_time, :price, :category_id, addition_images: [])
  end

  def query_search
    @q = Product.ransack(params[:q])
  end

  def get_categories
    @categories = Category.all
  end
end
