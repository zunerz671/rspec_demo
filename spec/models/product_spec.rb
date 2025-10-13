require 'rails_helper'

RSpec.describe Product, type: :model do
    it "can create a Product with the default factory" do
    product = create(:product)


    expect(product).to be_valid
  end
end
