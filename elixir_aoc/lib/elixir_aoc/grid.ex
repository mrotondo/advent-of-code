defmodule ElixirAoc.Grid do
  alias __MODULE__
  alias ElixirAoc.Vector2

  defstruct cells: [[]], size: %Vector2{}

  def from_string(input) do
    cells =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(&String.graphemes/1)

    size = %Vector2{x: Enum.count(Enum.at(cells, 0)), y: Enum.count(cells)}
    %Grid{cells: cells, size: size}
  end

  def at(grid, position, default \\ nil)

  def at(%Grid{cells: _cells}, %Vector2{x: x, y: y}, default) when x < 0 or y < 0, do: default

  def at(%Grid{cells: cells}, %Vector2{x: x, y: y}, default) do
    cells |> Enum.at(y, []) |> Enum.at(x, default)
  end
end
