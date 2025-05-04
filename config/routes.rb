Rails.application.routes.draw do
  
  devise_for :users
  scope "(:locale)", locale: /en|ar/ do
    devise_scope :user do
      get "/users/sign_out" => "devise/sessions#destroy"
    end

    resources :banners do
      member do
        patch "publish"
        patch "unpublish"
      end
    end

    resources :reports do
      collection do
        get :most_ordered
        get :cancelled_ordered
        get :daily_sales_hour
        get :employee_performance
        get :daily_sales_days
      end
    end

    resources :website_infos do
      collection do
        get :about_us
        get :contact_us
      end
    end

    resources :order_products do
      member do 
        patch :update_status
        patch :update_quantity
      end
    end

    resources :categories

    resources :products do
      member do
        patch :published
        patch :unpublished
      end
      collection do
        get :menu
        get :managing
        get :search
        get :products
      end
    end

    resources :orders do
      member do
        get :cart
        get :active_order
        patch :update_order_status
        patch :confirm_order
        get :print
      end
      collection do
        get :empty_cart
      end
    end

    post '/cart/add', to: 'orders#add_to_cart', as: 'add_to_cart'
    root "products#index"
    
end
end
