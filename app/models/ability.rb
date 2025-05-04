class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new  
    can :show, Category
    can :read, Product
    can :menu , Product
    can :about_us, WebsiteInfo  
    can :contact_us, WebsiteInfo 

    if user.authority == USER_AUTH_ADMIN
      can :manage, :all  
    elsif user.authority == USER_AUTH_KITCHEN
      can :read, Order 
      can :update_status, OrderProduct

    elsif user.authority == USER_AUTH_WAITER
      can :manage, Order
      can :update_status, OrderProduct
      can :update_quantity, OrderProduct
    end


  end
end
