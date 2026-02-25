require "test_helper"

class PlayerTest < ActiveSupport::TestCase
  test "valid player" do
    player = Player.new(club: clubs(:one), first_name: "Test", last_name: "Player", gender: :male)
    assert player.valid?
  end

  test "requires first_name" do
    player = Player.new(club: clubs(:one), last_name: "Player", gender: :male)
    assert_not player.valid?
    assert_includes player.errors[:first_name], "can't be blank"
  end

  test "requires last_name" do
    player = Player.new(club: clubs(:one), first_name: "Test", gender: :male)
    assert_not player.valid?
    assert_includes player.errors[:last_name], "can't be blank"
  end

  test "requires gender" do
    player = Player.new(club: clubs(:one), first_name: "Test", last_name: "Player")
    assert_not player.valid?
    assert_includes player.errors[:gender], "can't be blank"
  end

  test "user is optional" do
    player = Player.new(club: clubs(:one), first_name: "Test", last_name: "Player", gender: :female)
    assert player.valid?
  end

  test "grade_level is optional" do
    player = Player.new(club: clubs(:one), first_name: "Test", last_name: "Player", gender: :male)
    assert_nil player.grade_level
    assert player.valid?
  end

  test "gender enum" do
    player = players(:one)
    assert player.male?
  end

  test "plus_minus enum" do
    player = players(:two)
    assert player.plus?
  end

  test "full_name" do
    player = players(:one)
    assert_equal "Alice Smith", player.full_name
  end

  test "default plus_minus is neutral" do
    player = Player.create!(club: clubs(:one), first_name: "New", last_name: "Player", gender: :male)
    assert player.neutral?
  end
end
