class OrderProductsController < ApplicationController
  before_action :set_order_product, only: %i[ show destroy ]
  load_and_authorize_resource


  def create
    @order_product = OrderProduct.new(order_product_params)
    respond_to do |format|
      if @order_product.save
        format.html { redirect_to @order_product, notice: "Order product was successfully created." }
        format.json { render :show, status: :created, location: @order_product }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @order_product.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    order = @order_product.order
    @order_product.destroy!
    order.update(total_amount: order.order_products.sum("quantity * price"))

    if order.order_products.count == 0
      redirect_to empty_cart_orders_path
    else
      redirect_to request.referer, notice: "Product deleted"
    end
  end

  def update_status
    @order_product = OrderProduct.find(params[:id])
    if @order_product.update(status: params[:order_product][:status])
      flash[:notice] =  "Status updated successfully!"
    else
      flash[:alert] =  "Failed to update status. #{@product.errors.full_messages.join(", ")}"
    end

    number_status = @order_product.order.order_products.select("COUNT(distinct(status)) as num")
    puts number_status
    if number_status.first.num == 1
      @order_product.order.update(status: @order_product.order.order_products.first.status)
    end
    redirect_to orders_path
  end

  def update_quantity
    order_product = OrderProduct.find(params[:id])
    if order_product.update(quantity: params[:quantity])
      order_product.order.update(total_amount: order_product.order.order_products.sum("quantity * price"))
      redirect_to cart_order_path(order_product.order), notice: "Quantity updated successfully"
    else
      redirect_to cart_order_path(order_product.order), alert: "Unable to update quantity"
    end
  end

  private
    def set_order_product
      @order_product = OrderProduct.find(params[:id])
    end

    def order_product_params
        params.require(:order_product).permit(:status, :quantity)
    end
end
