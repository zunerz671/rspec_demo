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
end
