class HomeController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:add_product, :remove_product]

  $products = ["Молоко", "Хлеб", "Сыр", "Яблоки"] if $products.nil?

  def index
    @time = Time.now
    @products = $products
    @x = 67
    @count = 0
  end

  def add_product
    raw_name = params[:product_name]
    name = raw_name.strip

    if name.present?
  
      existing = $products.any? { |p| p.strip.downcase == name.downcase }

      unless existing
        $products << name
      end
    end
    
    redirect_to root_path
  end

  def remove_product
    $products.delete(params[:product_name])
    redirect_to root_path
  end
end