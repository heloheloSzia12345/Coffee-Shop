require "test_helper"

class OrderFlowTest < ActionDispatch::IntegrationTest
  test "full customer flow from login to order confirmation and logout" do
    user = users(:bela)
    product = products(:cappuccino)

    get login_url
    assert_response :success

    post login_url, params: { email: user.email, password: "jelszo123" }
    assert_redirected_to dashboard_url
    follow_redirect!
    assert_response :success

    get offers_url
    assert_response :success

    assert_difference("OrderItem.count", 1) do
      post add_to_cart_url(product.id)
    end
    assert_redirected_to offers_url

    get cart_url
    assert_response :success

    post orders_url, params: {
      notes: "Integrációs teszt rendelés",
      payment_method: "Bankkártya"
    }
    order = Order.completed.last
    assert_redirected_to order_confirmation_url(order_id: order.id)
    follow_redirect!
    assert_response :success
    assert_select "h2", "Köszönjük a megrendelést!"

    delete logout_url
    assert_redirected_to login_url
    assert_nil session[:user]
  end
end
