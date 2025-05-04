class OrdersController < ApplicationController
  before_action :set_order, only: %i[ show edit confirm_order destroy cart print]
  before_action :make_active_order_in_cart, only: [ :add_to_cart, :cart, :empty_cart ]
  before_action :set_search, only: [ :index ]

  load_and_authorize_resource

  def index
    if is_user_kitchen?
      @orders = @q.result.where(status: [ ORDER_STATUS_INKITCHEN, ORDER_STATUS_READY_FOR_PICK_UP, ORDER_PRODUCT_STATUS_INPREPARATION ]).order(created_at: :desc)
    elsif is_user_waiter?
      @orders = @q.result(distinct: true).where(user_id: current_user.id).order(created_at: :desc)
    elsif is_user_admin?
      @orders = @q.result(distinct: true).order(created_at: :desc)
    end
  end

  def show
  end

  def print
    render "orders/show", layout: 'print_layout'
  end
  def new
    @order = Order.new
  end

  def edit
  end

  def create
    @order = Order.new(order_params)
    @order.user = current_user
    @order.status = ORDER_PRODUCT_STATUS_DRAFT

    respond_to do |format|
      if @order.save
        format.html { redirect_to @order, notice: "Order was successfully created." }
        format.json { render :show, status: :created, location: @order }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @order.errors, status: :unprocessable_entity }
      end
    end
  end

  def confirm_order
    if params[:order][:status] == ORDER_STATUS_DRAFT
      @order.update(status: ORDER_STATUS_DRAFT)
    else
      @order.update(status: ORDER_STATUS_INKITCHEN)
    end

    @order.order_products.each do |order_product|
      order_product.update(status: @order.status)
    end

    if @order.update(order_params)
      session[:order_id] = nil
      redirect_to @order, notice: "Order was successfully updated."
    else
        render :cart
    end
  end

  def destroy
    @order.destroy!
    respond_to do |format|
      format.html { redirect_to orders_path, status: :see_other, notice: "Order was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def add_to_cart
    product = Product.find(params[:product_id])
    quantity = params[:quantity].to_i # convert to integer 0 beacuse its null

    @order = current_order || create_new_order
    order_item = @order.order_products.find_by(product_id: product.id)

    if order_item
      order_item.update(quantity: order_item.quantity + quantity)
    else
      @order.order_products.create(product_id: product.id, quantity: quantity, price: product.price, status: ORDER_PRODUCT_STATUS_DRAFT)
    end

    @order.update(total_amount: @order.order_products.sum("quantity * price"))
    redirect_to request.referer, notice: "Product added to cart!"
  end

  def cart
      @order_products = @order.order_products
  end

  def create_new_order
    order = Order.create(
      user_id: current_user.id,
      status: ORDER_STATUS_ACTIVE,
      payment_status: ORDER_PAYMENT_STATUS_UNPAID,
      total_amount: 0.0
    )
    session[:order_id] = order.id
    order
  end

  def update_order_status
    @order = Order.find(params[:id])
    if @order.update(status: params[:order][:status])
      redirect_to orders_path, notice: "Status updated successfully!"
    else
      redirect_to orders_path, alert: "Failed to update status."
    end

    if @order.status == ORDER_STATUS_PAID
      @order.update(payment_status: ORDER_PAYMENT_STATUS_PAID)
    end
  end

  def empty_cart
    @order_products = []
  end

  def active_order
    if @order.update(status: ORDER_STATUS_ACTIVE)
      flash[:notice] = "Your order is now active."
    else
      flash[:alert] = "Unable to activate your order. #{@order.errors.full_messages.join(", ")}"
    end
    redirect_to cart_order_path(session[:order_id])
  end

  def make_active_order_in_cart # make active order indise the cart
    active_order = current_user.orders.find_by(status: ORDER_STATUS_ACTIVE)
    if active_order
      session[:order_id] = active_order.id
    end
  end

  private
    def current_order
      @current_order = Order.find_by(id: session[:order_id], user_id: current_user.id, status: [ ORDER_STATUS_ACTIVE ])
    end

    def set_order
      @order = Order.find(params[:id])
    end

    def order_params
      params.require(:order).permit(:customer_name, :table_num, :notes)
    end

    def set_search
      @q = Order.ransack(params[:q])
    end
end
