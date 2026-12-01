require "test_helper"

class OrderItemTest < ActiveSupport::TestCase
  test "valid order item" do
    item = order_items(:cart_item_one)
    assert item.valid?
  end

  test "quantity must be greater than zero" do
    item = OrderItem.new(
      order: orders(:anna_cart),
      product: products(:latte),
      quantity: 0,
      unit_price: 600
    )
    assert_not item.valid?
  end
end
