class ProductsController < ApplicationController
  def index
    @products = Product.all

    render json: @products
  end

  def show
    @product = Product.find(params[:id])

    render json: @product
  end

  def create
    @product = Product.new(
      name: params[:name],
      price: params[:price],
      available: false
    )

    if @product.save
      render json: @product, status: :created
    else
      render json: @product.errors, status: :unprocessable_entity
    end
  end
end
