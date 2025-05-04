module ProductsHelper

  def is_product_published(product)
    @product.status == PRODUCT_STATUS_PUBLISHED
  end

  def is_product_unpublished(product)
   @product.status == PRODUCT_STATUS_UNPUBLISHED
  end

  def get_product_statuses
    [
      [t('status.published'), PRODUCT_STATUS_PUBLISHED],   
      [t('status.unpublished'), PRODUCT_STATUS_UNPUBLISHED]
    ]
  end 
end
