defmodule ElixirAoc.Y2026.D04Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D04

  cases = [
    {"rgbrgbrgbr", 3},
    {"?rv", 2},
    {"o??v???y", 5},
    {"??bg?v??", 4},
    {"??b?????", 1},
    {"???", 1}
  ]

  for {{input, correct_answer}, i} <- cases |> Enum.with_index() do
    @input input
    @correct_answer correct_answer

    test "minimum_instruction_length/#{i}" do
      instruction_length =
        @input
        |> String.graphemes()
        |> D04.minimum_instruction_length()

      assert instruction_length == @correct_answer,
             "failed on #{@input}\nAnswer was #{instruction_length} when it should have been #{@correct_answer}"
    end
  end
end
