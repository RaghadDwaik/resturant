module OrdersHelper
  def get_order_statuses
    [ 
      [t('order.active'), ORDER_STATUS_ACTIVE], 
      [t('order.inkitchen'), ORDER_STATUS_INKITCHEN],
      [t('order.completed'), ORDER_STATUS_COMPLETED],
      [t('order.cancelled'), ORDER_STATUS_CANCELLED],
      [t('order.paid'), ORDER_STATUS_PAID],
      [t('order.unpaid'), ORDER_STATUS_UNPAID],
      [t('order.draft'), ORDER_STATUS_DRAFT],
      [t('order.readyforpickup'), ORDER_STATUS_READY_FOR_PICK_UP],
      [t('order.pickedup'), ORDER_STATUS_PICKED_UP],
    ]
  end

  def get_order_date_format(order)
     order.created_at.strftime('%Y-%m-%d %H:%M:%S')    
  end
end
