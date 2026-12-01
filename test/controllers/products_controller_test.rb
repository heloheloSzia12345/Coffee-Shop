require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  setup do
    post login_url, params: { email: users(:anna).email, password: "titok" }
  end

  test "should get offers index with products table" do
    get offers_url
    assert_response :success
    assert_select "table.data-table" do
      assert_select "tbody tr", 3
    end
  end

  test "should filter products by query" do
    get offers_url, params: { query: "Latte" }
    assert_response :success
    assert_select "table.data-table tbody tr", 1
  end
end
