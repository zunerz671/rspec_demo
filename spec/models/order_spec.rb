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

  describe "scopes" do
    describe ".cancelled" do
      it "returns only cancelled orders" do
        cancelled_order = create(:order, cancelled: true)
        active_order = create(:order, cancelled: false)

        result = Order.cancelled
        expect(result).to include(cancelled_order)
        expect(result).not_to include(active_order)
      end
    end

    describe ".active" do
      it "returns only active (not cancelled) orders" do
        create(:order, cancelled: true)
        active_order = create(:order, cancelled: false)

        result = Order.active
        expect(result).to eq([ active_order ])
      end
    end
  end
end
