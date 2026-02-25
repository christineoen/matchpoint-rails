require "test_helper"

class CourtTest < ActiveSupport::TestCase
  test "valid court" do
    court = Court.new(club: clubs(:two), name: "Court 2", surface: "grass", position: 2)
    assert court.valid?
  end

  test "requires name" do
    court = Court.new(club: clubs(:one), surface: "grass", position: 3)
    assert_not court.valid?
    assert_includes court.errors[:name], "can't be blank"
  end

  test "requires surface" do
    court = Court.new(club: clubs(:one), name: "Court 3", position: 3)
    assert_not court.valid?
    assert_includes court.errors[:surface], "can't be blank"
  end

  test "requires position" do
    court = Court.new(club: clubs(:one), name: "Court 3", surface: "grass")
    assert_not court.valid?
    assert_includes court.errors[:position], "can't be blank"
  end

  test "unique name within club" do
    duplicate = Court.new(club: clubs(:one), name: "Court 1", surface: "clay", position: 5)
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end

  test "ordered scope" do
    courts = Court.where(club: clubs(:one)).ordered
    assert_equal 1, courts.first.position
    assert_equal 2, courts.last.position
  end
end
