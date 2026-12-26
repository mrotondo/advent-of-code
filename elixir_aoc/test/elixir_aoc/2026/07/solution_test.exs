defmodule ElixirAoc.Y2026.D07Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D07

  @input """
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  test "coordinates" do
    instructions = D07.parse(@input)
    assert D07.coordinates(instructions, "SHOVEL") == {10185, 13797}
  end

  test "parse" do
    expected_output = %{
      "A" => [{:at, 10606, 13707}],
      "B" => [{:from, "A", 17, -161}],
      "C" => [{:from, "D", -91, 60}],
      "E" => [{:at, 10379, 13888}],
      "G" => [{:from, "H", 0, 0}],
      "SHOVEL" => [{:between, "F", "C"}],
      "F" => [{:at, 9960, 13817}],
      "D" => [{:between, "E", "B"}]
    }

    assert D07.parse(@input) == expected_output
  end
end
