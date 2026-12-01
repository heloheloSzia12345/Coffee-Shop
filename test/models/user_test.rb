require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user with fixture data" do
    user = users(:anna)
    assert user.valid?
    assert_equal "Anna", user.first_name
    assert_equal 10, user.max_points
  end

  test "user invalid without name or email" do
    u = User.new
    assert_not u.save
    assert_includes u.errors[:name], "can't be blank"
    assert_includes u.errors[:email], "can't be blank"
  end

  test "email must be unique" do
    duplicate = User.new(
      name: "Másik Anna",
      email: users(:anna).email,
      password: "titok",
      password_confirmation: "titok"
    )
    assert_not duplicate.save
  end

  test "password confirmation must match" do
    u = User.new(
      name: "Teszt Elek",
      email: "elek@example.com",
      password: "titok",
      password_confirmation: "masik_jelszo"
    )
    assert_not u.valid?
  end

  test "authentication succeeds with valid credentials and fails with wrong password" do
    authenticated = User.authenticate("anna@example.com", "titok")
    assert_equal users(:anna), authenticated

    assert_nil User.authenticate("anna@example.com", "rossz_jelszo")
    assert_nil User.authenticate("nincsilyen@example.com", "titok")
  end
end
