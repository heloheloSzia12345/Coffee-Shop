require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    post login_url, params: { email: users(:anna).email, password: "titok" }
  end

  test "should get cart page" do
    get cart_url
    assert_response :success
  end

  test "should add item to cart and change quantity" do
    assert_difference("OrderItem.count", 1) do
      post add_to_cart_url(products(:latte).id)
    end
    assert_redirected_to offers_url

    item = orders(:anna_cart).order_items.find_by(product: products(:latte))
    patch increase_cart_item_url(item.id)
    assert_equal 2, item.reload.quantity

    patch decrease_cart_item_url(item.id)
    assert_equal 1, item.reload.quantity
  end

  test "should create order and add loyalty point" do
    initial_points = users(:anna).points

    post orders_url, params: {
      notes: "Extra forrón",
      payment_method: "Bankkártya"
    }

    order = orders(:anna_cart).reload
    assert_equal "completed", order.status
    assert_equal initial_points + 1, users(:anna).reload.points
    assert_redirected_to order_confirmation_url(order_id: order.id)

    follow_redirect!
    assert_response :success
  end
end
