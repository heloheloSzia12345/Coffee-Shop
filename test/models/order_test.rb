require "test_helper"

class OrderTest < ActiveSupport::TestCase
  test "subtotal and calculated_total compute correctly" do
    order = orders(:anna_completed)
    assert_equal 1100, order.subtotal
    assert_equal 1100, order.calculated_total

    order.discount = 500
    assert_equal 600, order.calculated_total
  end

  test "current_cart_for returns existing cart or creates a new one" do
    anna_cart = Order.current_cart_for(users(:anna))
    assert_equal orders(:anna_cart), anna_cart

    bela_cart = Order.current_cart_for(users(:bela))
    assert_equal "cart", bela_cart.status
    assert_equal users(:bela), bela_cart.user
  end
end
