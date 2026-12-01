require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "valid product" do
    product = products(:cappuccino)
    assert product.valid?
  end

  test "product requires name and non-negative price" do
    p1 = Product.new(price: 500)
    assert_not p1.valid?

    p2 = Product.new(name: "Hibás kávé", price: -100)
    assert_not p2.valid?
  end
end
