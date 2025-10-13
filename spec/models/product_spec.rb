require 'rails_helper'

RSpec.describe Product, type: :model do
    it "can create a Product with the default factory" do
    product = create(:product)

    expect(product).to be_valid
  end

  describe "scopes" do
    describe ".available" do
      it "returns only available products" do
        available_product = create(:product, available: true)
        active_product = create(:product, available: false)

        result = Product.available
        expect(result).to include(available_product)
        expect(result).not_to include(active_product)
      end
    end

    describe ".active" do
      it "returns only active (not available) products" do
        create(:product, available: true)
        active_product = create(:product, available: false)

        result = Product.active
        expect(result).to eq([ active_product ])
      end
    end
  end
end
