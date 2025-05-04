module OrderProductsHelper
  def get_order_product_status_draft
    [   
      [t('order.draft'), ORDER_PRODUCT_STATUS_DRAFT],
    ]
  end

  def get_order_product_status_contact
    [   
      [t('order.contactwithkitchen'), ORDER_PRODUCT_STATUS_CONTACT_WITH_KITCHEN],
      [t('order.inkitchen'), ORDER_PRODUCT_STATUS_INKITCHEN],
      [t('order.Inpreparation'), ORDER_PRODUCT_STATUS_INPREPARATION],
      [t('order.readyforpickup'), ORDER_PRODUCT_STATUS_READY_FOR_PICK_UP],
      [t('order.pickedup'), ORDER_PRODUCT_STATUS_PICKED_UP],
      [t('order.cancelled'), ORDER_PRODUCT_STATUS_CANCELLED],
      [t('order.completed'), ORDER_PRODUCT_STATUS_COMPLETED],
    ]
  end

  def get_order_product_status_readyforpickup
    [   
      [t('order.contactwithkitchen'), ORDER_PRODUCT_STATUS_CONTACT_WITH_KITCHEN],
      [t('order.readyforpickup'), ORDER_PRODUCT_STATUS_READY_FOR_PICK_UP],
      [t('order.pickedup'), ORDER_PRODUCT_STATUS_PICKED_UP],
      [t('order.cancelled'), ORDER_PRODUCT_STATUS_CANCELLED],
      [t('order.completed'), ORDER_PRODUCT_STATUS_COMPLETED],
    ]
  end


  def get_order_product_status_pickedup
    [   
      [t('order.contactwithkitchen'), ORDER_PRODUCT_STATUS_CONTACT_WITH_KITCHEN],
      [t('order.pickedup'), ORDER_PRODUCT_STATUS_PICKED_UP],
      [t('order.cancelled'), ORDER_PRODUCT_STATUS_CANCELLED],
      [t('order.completed'), ORDER_PRODUCT_STATUS_COMPLETED],
    ]
  end

  def get_order_product_status_kitchen
    [   
      [t('order.contactwithkitchen'), ORDER_PRODUCT_STATUS_CONTACT_WITH_KITCHEN],
      [t('order.inkitchen'), ORDER_PRODUCT_STATUS_INKITCHEN],
      [t('order.Inpreparation'), ORDER_PRODUCT_STATUS_INPREPARATION],
      [t('order.readyforpickup'), ORDER_PRODUCT_STATUS_READY_FOR_PICK_UP],
      [t('order.pickedup'), ORDER_PRODUCT_STATUS_PICKED_UP],
      [t('order.cancelled'), ORDER_PRODUCT_STATUS_CANCELLED],
      [t('order.completed'), ORDER_PRODUCT_STATUS_COMPLETED],
    ]
  end

  def get_order_product_status_completed
    [   
      [t('order.completed'), ORDER_PRODUCT_STATUS_COMPLETED],
    ]
  end

  def get_order_product_status_cancelled
    [   
      [t('order.cancelled'), ORDER_PRODUCT_STATUS_CANCELLED],
    ]
  end

  def get_order_product_status_active
    [   
      [t('order.active'), ORDER_PRODUCT_STATUS_ACTIVE],
    ]
  end


  def get_order_product_statuses(order_product)
    if order_product.status == ORDER_PRODUCT_STATUS_DRAFT
      get_order_product_status_draft
    elsif order_product.status == ORDER_PRODUCT_STATUS_CONTACT_WITH_KITCHEN
      get_order_product_status_contact
    elsif order_product.status == ORDER_PRODUCT_STATUS_INKITCHEN
      get_order_product_status_kitchen
    elsif order_product.status == ORDER_PRODUCT_STATUS_COMPLETED
      get_order_product_status_completed
    elsif order_product.status == ORDER_PRODUCT_STATUS_CANCELLED
      get_order_product_status_cancelled
    elsif order_product.status == ORDER_PRODUCT_STATUS_ACTIVE
      get_order_product_status_active
    elsif order_product.status == ORDER_PRODUCT_STATUS_INPREPARATION
      get_order_product_status_contact
    elsif order_product.status == ORDER_PRODUCT_STATUS_READY_FOR_PICK_UP
      get_order_product_status_readyforpickup
    elsif order_product.status == ORDER_PRODUCT_STATUS_PICKED_UP
      get_order_product_status_pickedup
    else
      []
    end
  end 
end
