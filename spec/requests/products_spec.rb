require 'rails_helper'

RSpec.describe "Products", type: :request do
  describe "GET /index" do
    it "returns all products" do
      create_list(:product, 3)
      get "/products"

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data.size).to eq(3)
    end
  end

  describe "GET/product/:id - show" do
    it "returns the specified product" do
      product = create(:product)
      get "/products/#{product.id}"

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data["name"]).to eq("Product")
    end
  end

  describe "POST /products - create" do
    it "creates a new product with valid data" do
      product_params = { name: "Table", price: 15, available: false }
      post "/products", params: product_params

      expect(response).to have_http_status(:created)
      data = JSON.parse(response.body)
      expect(data["name"]).to eq("Table")
      expect(data["price"]).to eq(15)
    end

    it "returns an error with invalid data" do
      post "/products", params: { name: "" }
      post "/products", params: { price: "fifteen" }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
