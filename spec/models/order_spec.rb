require 'rails_helper'

RSpec.describe Order, type: :model do
  it "can create an order with the default factory" do
    order = create(:order)
    # order = Order.create!(cancelled: false)

    # order = Order.create!(item_name: "Something else", cancelled: false) - good to go created in rspec

    # order = Order.create!(cancelled: false) - failed in rspec.
    expect(order).to be_valid
    # expect(order.item_name).to eq("Sample Item")
  end
end
