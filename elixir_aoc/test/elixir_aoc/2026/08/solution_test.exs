defmodule ElixirAoc.Y2026.D08Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D08

  @input """
  Seed: abcde
  Password start: 60
  Password length: 8
  """

  describe "find_character" do
    test "when i is in the seed" do
      assert D08.find_character("abc", 0) == "a"
      assert D08.find_character("abc", 1) == "b"
      assert D08.find_character("abc", 2) == "c"
    end

    test "when i is in the first step span" do
      assert D08.find_character("abc", 3) == "a"
    end

    test "when i is in a later step span" do
      assert D08.find_character("abc", 4) == "c"
      assert D08.find_character("abc", 5) == "b"
    end

    test "when i is in a much later step span" do
      assert D08.find_character("abcde", 59) == "d"
    end
  end

  test "triangular_number" do
    assert D08.triangular_number(1) == 1
    assert D08.triangular_number(2) == 3
    assert D08.triangular_number(3) == 6
    assert D08.triangular_number(4) == 10
    assert D08.triangular_number(5) == 15

    assert D08.triangular_number(10) == 55
    assert D08.triangular_number(11) == 66
  end

  test "triangular_numbers_to_reach" do
    assert D08.triangular_numbers_to_reach(1) == 1
    assert D08.triangular_numbers_to_reach(45) == 9
    assert D08.triangular_numbers_to_reach(46) == 10
    assert D08.triangular_numbers_to_reach(55) == 10
    assert D08.triangular_numbers_to_reach(56) == 11
  end

  test "generate_password" do
    assert D08.generate_password({"abcde", 60, 8}) == "dceacbed"
  end

  test "parse" do
    expected_output = {"abcde", 60, 8}

    assert D08.parse(@input) == expected_output
  end
end
