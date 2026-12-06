defmodule ElixirAoc.Y2026.D03 do
  alias ElixirAoc.Loader
  alias ElixirAoc.StringTools
  alias ElixirAoc.Vector2

  def run do
    input = System.argv() |> Loader.input_arg() |> File.read!()
    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    count_squares(input, :axis_aligned)
  end

  def part_2(input) do
    count_squares(input, :any_rotation)
  end

  defp count_squares(input, rotation) do
    vertex_positions = StringTools.positions(input, "#")

    vertex_positions
    |> Task.async_stream(&count_squares_at(vertex_positions, &1, rotation))
    |> Enum.sum_by(fn {:ok, count} -> count end)
  end

  defp second_vertex?(v1, %Vector2{x: x, y: y}, :axis_aligned), do: x > v1.x and y == v1.y

  defp second_vertex?(v1, %Vector2{x: x, y: y}, :any_rotation), do: x > v1.x and y >= v1.y

  defp count_squares_at(vertex_positions, v1, rotation) do
    Enum.count(vertex_positions, fn v2 ->
      second_vertex?(v1, v2, rotation) and square?(vertex_positions, v1, v2)
    end)
  end

  defp square?(vertex_positions, v1, v2) do
    e1 = Vector2.subtract(v2, v1)
    v3 = Vector2.add(v2, %Vector2{x: -e1.y, y: e1.x})
    v4 = Vector2.add(v3, %Vector2{x: -e1.x, y: -e1.y})
    v3 in vertex_positions and v4 in vertex_positions
  end
end
