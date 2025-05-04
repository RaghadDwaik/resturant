class ReportsController < ApplicationController
  before_action :set_order
  before_action :set_this_week_date_range
  load_and_authorize_resource :order

  def most_ordered
    if params[:q].present?
      @most_ordered = OrderProduct.joins(:order, :product).where(order_id: @orders.select(:id))
      .group(:product_id).sum(:quantity)
    else
      @most_ordered = OrderProduct.joins(:order, :product)
       .where(order_id: @orders.select(:id)).where("orders.created_at BETWEEN ? AND ?", @start_of_this_week, @end_of_today)
        .group(:product_id).sum(:quantity) 
    end

    @most_ordered_data = @most_ordered.map do |product_id, quantity|
      [get_translated_name(Product.find(product_id)), quantity]
    end
  end

  def cancelled_ordered
    if params[:q].present?
      @cancelled_ordered = OrderProduct.joins(:order, :product).where(order_id: @orders.select(:id))
        .where(status: ORDER_PRODUCT_STATUS_CANCELLED).group(:product_id).sum(:quantity)
    else
      @cancelled_ordered = OrderProduct.joins(:order, :product)
        .where(order_id: @orders.select(:id)).where(status: ORDER_PRODUCT_STATUS_CANCELLED).where("orders.created_at BETWEEN ? AND ?", @start_of_this_week, @end_of_today)
        .group(:product_id).sum(:quantity)
    end

    @cancelled_ordered_data = @cancelled_ordered.map do |product_id, quantity|
      product = Product.find(product_id)  
      [get_translated_name(product), quantity]
    end
  end

  def daily_sales_hour
    if params[:q].present?
      orders_by_hour = @orders.group("strftime(' %H:00', orders.created_at)")
      @orders_by_hour = [
        { name: "Total Sales", data: orders_by_hour.sum(:total_amount) },
        { name: "Order Count", data: orders_by_hour.count }
      ]
    else
      orders_by_hour = @orders.where("created_at BETWEEN ? AND ?", @start_of_this_week, @end_of_today)
                              .group("strftime(' %H:00', orders.created_at)")
      @orders_by_hour = [
        { name: "Total Sales", data: orders_by_hour.sum(:total_amount) },
        { name: "Order Count", data: orders_by_hour.count }
      ]
    end
  end

  def employee_performance
    if params[:q].present?
      @employee_performance_data = @orders.joins(:user).where.not(status: ORDER_STATUS_CANCELLED).group("users.email").count
    else
      @employee_performance_data = @orders
      .joins(:user).where.not(status: ORDER_STATUS_CANCELLED).where("orders.created_at BETWEEN ? AND ?", @start_of_this_week, @end_of_today).group("users.email").count
    end
  end 

  def daily_sales_days
    if params[:q].present?
      orders_by_day = @orders.group_by_day(:created_at)
      @orders_by_day = [
        { name: "Total Sales", data: orders_by_day.sum(:total_amount) },
        { name: "Order Count", data: orders_by_day.count }
      ]
    else
      orders_by_day = @orders.where("created_at BETWEEN ? AND ?", @start_of_this_week, @end_of_today)
                             .group_by_day(:created_at)
      @orders_by_day = [
        { name: "Total Sales", data: orders_by_day.sum(:total_amount) },
        { name: "Order Count", data: orders_by_day.count }
      ]
    end
  end

  def set_order
    @q = Order.ransack(params[:q])
    @orders = @q.result(distinct: true)
  end

  def set_this_week_date_range
    @start_of_this_week = Time.current.beginning_of_week(:thursday)
    @end_of_today = Time.current.end_of_day
  end
end
