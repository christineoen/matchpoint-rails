require "test_helper"

class ClubTest < ActiveSupport::TestCase
  test "valid club" do
    club = Club.new(name: "Test Club")
    assert club.valid?
  end

  test "requires name" do
    club = Club.new
    assert_not club.valid?
    assert_includes club.errors[:name], "can't be blank"
  end

  test "generates slug from name" do
    club = Club.create!(name: "My Great Tennis Club")
    assert_equal "my-great-tennis-club", club.slug
  end

  test "does not overwrite provided slug" do
    club = Club.create!(name: "Test Club", slug: "custom-slug")
    assert_equal "custom-slug", club.slug
  end

  test "has many associations" do
    club = clubs(:one)
    assert_respond_to club, :memberships
    assert_respond_to club, :users
    assert_respond_to club, :players
    assert_respond_to club, :courts
    assert_respond_to club, :grade_levels
  end
end
