require "application_system_test_case"

class CoffeeShopFlowTest < ApplicationSystemTestCase
  test "user logs in and places an order through the browser" do
    visit login_url

    fill_in "Email cím", with: users(:bela).email
    fill_in "Jelszó", with: "jelszo123"
    click_button "Bejelentkezés"

    assert_text "Szia Béla!"

    within("nav") do
      click_on "Ajánlatok"
    end
    assert_text "Cappuccino"

    first(:button, "Kosárba +").click
    click_on "Tovább a kosárhoz →"

    assert_text "Kosarad"
    click_on "Megrendelés leadása"

    assert_text "Köszönjük a megrendelést!"
  end
end
