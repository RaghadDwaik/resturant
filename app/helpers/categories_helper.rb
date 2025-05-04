module CategoriesHelper

  def get_category
    Category.all.map do |cat|
      [I18n.locale == :ar ? cat.name_ar : cat.name_en, cat.id]
    end
  end
  
end
