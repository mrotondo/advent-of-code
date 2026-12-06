defmodule ElixirAoc.StringTools do
  alias ElixirAoc.Vector2

  def positions(input, character) do
    for {line, y} <- input |> String.split("\n", trim: true) |> Enum.with_index(),
        {^character, x} <- line |> String.graphemes() |> Enum.with_index(),
        into: MapSet.new() do
      %Vector2{x: x, y: y}
    end
  end
end
