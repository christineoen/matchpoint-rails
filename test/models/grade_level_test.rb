require "test_helper"

class GradeLevelTest < ActiveSupport::TestCase
  test "valid grade level" do
    gl = GradeLevel.new(club: clubs(:two), name: "Advanced", rank: 5)
    assert gl.valid?
  end

  test "requires name" do
    gl = GradeLevel.new(club: clubs(:one), rank: 99)
    assert_not gl.valid?
    assert_includes gl.errors[:name], "can't be blank"
  end

  test "requires rank" do
    gl = GradeLevel.new(club: clubs(:one), name: "Test")
    assert_not gl.valid?
    assert_includes gl.errors[:rank], "can't be blank"
  end

  test "unique name within club" do
    duplicate = GradeLevel.new(club: clubs(:one), name: "Grade 1", rank: 99)
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:name], "has already been taken"
  end

  test "unique rank within club" do
    duplicate = GradeLevel.new(club: clubs(:one), name: "Unique", rank: 1)
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:rank], "has already been taken"
  end

  test "ordered scope" do
    levels = GradeLevel.where(club: clubs(:one)).ordered
    assert_equal levels.first.rank, 1
    assert_equal levels.last.rank, 2
  end
end
