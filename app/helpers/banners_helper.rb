module BannersHelper

  def is_banner_published(banner)
    @banner.status == BANNER_STATUS_PUBLISHED
  end

  def is_banner_unpublished(banner)
   @banner.status == BANNER_STATUS_UNPUBLISHED
  end

  def get_banner_statuses
    [
      [t('status.published'), BANNER_STATUS_PUBLISHED],   
      [t('status.unpublished'), BANNER_STATUS_UNPUBLISHED]
    ]
  end 
end
