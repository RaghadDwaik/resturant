class ApplicationController < ActionController::Base
  helper_method :mobile_device? , :tablet_device? ,:total_number_cart,:current_order ,:get_translated_name,:is_user_admin?,:is_permission_team?,:has_permission?,:is_user_kitchen?,:is_user_waiter?,:get_translated_ingredients ,:get_translated_description ,:get_translated_title
  before_action :set_locale

  def current_order
    if user_signed_in? && session[:order_id]
      @current_order = Order.find_by(id: session[:order_id], user_id: current_user.id, status: [ORDER_STATUS_ACTIVE])
    end
  end
  
  def total_number_cart
    if current_order
      @order_products = current_order.order_products
      return @order_products.sum(:quantity)
    end
  end

  def mobile_device?
    browser.device.mobile?
  end

  def tablet_device?
    browser.device.tablet?
  end

  def has_permission?
    is_user_admin? || is_user_waiter?
  end

  def is_permission_team?
    is_user_admin? || is_user_waiter? || is_user_kitchen?
  end

  def is_user_kitchen?
    user_signed_in? and current_user.authority == USER_AUTH_KITCHEN
  end

  def is_user_waiter?
    user_signed_in? and current_user.authority == USER_AUTH_WAITER
  end

  def is_user_admin?
    user_signed_in? and current_user.authority == USER_AUTH_ADMIN
  end

  private
  def set_locale
    I18n.locale = params[:locale] || DEFAULT_LANGUAGE
  end

  def default_url_options
    { locale: I18n.locale }
  end

  def get_translated_name(category)
    I18n.locale == :ar ? category.name_ar : category.name_en
  end

  def get_translated_name(product)
    I18n.locale == :ar ? product.name_ar : product.name_en
  end

  def get_translated_ingredients(product)
    I18n.locale == :ar ? product.ingredients_ar : product.ingredients_en
  end

  def get_translated_title(website_info)
    I18n.locale == :ar ? website_info.title_ar : website_info.title_en
  end

  def get_translated_description(website_info)
    I18n.locale == :ar ? website_info.description_ar : website_info.description_en
  end
end
