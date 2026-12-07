defmodule ElixirAoc.Y2026.D05Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D05

  test "part 1" do
    input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

    assert D05.part_1(input) == 4268
  end

  test "part 2" do
    input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

    assert D05.part_2(input) == 35_332_647
  end

  test "append" do
    assert D05.press_button({:append, 3}, 0) == 3
    assert D05.press_button({:append, 3}, 3) == 33
  end

  test "multiply" do
    assert D05.press_button({:multiply, 11}, 0) == 0
    assert D05.press_button({:multiply, 11}, 123) == 1353
  end

  test "divide" do
    assert D05.press_button({:divide, 7}, 118) == 16
    assert D05.press_button({:divide, 7}, 16) == 2
  end

  test "replace" do
    assert D05.press_button({:replace, 1, 8}, 101) == 808
    assert D05.press_button({:replace, 0, 8}, 0) == 8
  end

  test "oct" do
    assert D05.press_button({:oct}, 123) == 173
    assert D05.press_button({:oct}, 173) == 255
  end

  test "bksp" do
    assert D05.press_button({:bksp}, 26) == 2
    assert D05.press_button({:bksp}, 2) == 0
    assert D05.press_button({:bksp}, 0) == 0
  end

  test "parse_buttons" do
    assert D05.parse_buttons("[9] [*9] [/2] [1->9] [oct] [bksp]") == [
             {:append, 9},
             {:multiply, 9},
             {:divide, 2},
             {:replace, 1, 9},
             {:oct},
             {:bksp}
           ]
  end

  describe "parse_button" do
    test "append" do
      assert D05.parse_button("5") == {:append, 5}
    end

    test "multiply" do
      assert D05.parse_button("*5") == {:multiply, 5}
    end

    test "divide" do
      assert D05.parse_button("/5") == {:divide, 5}
    end

    test "replace" do
      assert D05.parse_button("5->6") == {:replace, 5, 6}
    end

    test "oct" do
      assert D05.parse_button("oct") == {:oct}
    end

    test "bksp" do
      assert D05.parse_button("bksp") == {:bksp}
    end
  end
end
