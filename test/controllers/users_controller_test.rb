require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should get register page" do
    get register_url
    assert_response :success
  end

  test "should register new user" do
    assert_difference("User.count", 1) do
      post register_url, params: {
        user: {
          name: "Új Tesztelő",
          email: "uj@example.com",
          birth_date: "2000-01-01",
          password: "titok",
          password_confirmation: "titok"
        }
      }
    end
    assert_redirected_to dashboard_url
  end

  test "should redirect dashboard when not logged in" do
    get dashboard_url
    assert_redirected_to login_url
  end

  test "should show dashboard and profile when logged in" do
    post login_url, params: { email: users(:anna).email, password: "titok" }

    get dashboard_url
    assert_response :success

    get profile_url
    assert_response :success
  end

  test "should update settings in session" do
    post login_url, params: { email: users(:anna).email, password: "titok" }

    post update_settings_url, params: { language: "English", dark_mode: "1" }
    assert_redirected_to settings_url
    assert_equal "English", session[:language]
    assert_equal "1", session[:dark_mode]
  end
end
