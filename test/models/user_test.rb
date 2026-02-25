require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user" do
    user = User.new(email_address: "test@example.com", password: "password", first_name: "Test", last_name: "User")
    assert user.valid?
  end

  test "requires first_name" do
    user = User.new(email_address: "test@example.com", password: "password", last_name: "User")
    assert_not user.valid?
    assert_includes user.errors[:first_name], "can't be blank"
  end

  test "requires last_name" do
    user = User.new(email_address: "test@example.com", password: "password", first_name: "Test")
    assert_not user.valid?
    assert_includes user.errors[:last_name], "can't be blank"
  end

  test "full_name" do
    user = users(:one)
    assert_equal "Alice Smith", user.full_name
  end

  test "has many clubs through memberships" do
    user = users(:one)
    assert_includes user.clubs, clubs(:one)
  end
end
