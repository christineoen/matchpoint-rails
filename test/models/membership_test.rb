require "test_helper"

class MembershipTest < ActiveSupport::TestCase
  test "valid membership" do
    user = User.create!(email_address: "new@example.com", password: "password", first_name: "New", last_name: "User")
    membership = Membership.new(user: user, club: clubs(:one), role: :member)
    assert membership.valid?
  end

  test "role enum" do
    membership = memberships(:one)
    assert membership.admin?

    membership = memberships(:two)
    assert membership.member?
  end

  test "prevents duplicate user-club pair" do
    duplicate = Membership.new(user: users(:one), club: clubs(:one), role: :member)
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:user_id], "has already been taken"
  end
end
