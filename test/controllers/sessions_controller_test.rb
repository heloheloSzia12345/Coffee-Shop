require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  test "should get login page" do
    get login_url
    assert_response :success
    assert_select "h2", "Lépj be a törzsvendég fiókodba, vagy csatlakozz hozzánk!"
  end

  test "should login with valid credentials" do
    post login_url, params: { email: users(:anna).email, password: "titok" }
    assert_redirected_to dashboard_url
    assert_equal users(:anna).id, session[:user]
    assert_not_nil flash[:notice]
  end

  test "should not login with invalid password" do
    post login_url, params: { email: users(:anna).email, password: "hibas" }
    assert_response :unprocessable_entity
    assert_nil session[:user]
    assert_not_nil flash[:alert]
  end

  test "should logout" do
    post login_url, params: { email: users(:anna).email, password: "titok" }
    delete logout_url
    assert_redirected_to login_url
    assert_nil session[:user]
  end
end
