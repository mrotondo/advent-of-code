defmodule ElixirAoc.Y2026.D08Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D08

  @input """
  Seed: abcde
  Password start: 60
  Password length: 8
  """

  test "generate_password" do
    assert D08.generate_password({"abcde", 60, 8}, 1) == "dceacbed"
  end

  test "parse" do
    expected_output = {"abcde", 60, 8}

    assert D08.parse(@input) == expected_output
  end
end
