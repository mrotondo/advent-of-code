defmodule ElixirAoc.Y2026.D06 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    parse_neighbors(input)
  end

  def part_2(input) do
    input
  end

  def corners(neighbor_map) do
    neighbor_map
    |> Map.filter(fn {_, neighbors} -> MapSet.size(neighbors) == 2 end)
  end

  def parse_neighbors(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(%{}, fn
      line, neighbor_map ->
        [node | neighbors] = line |> String.split(["-", ","]) |> Enum.map(&String.to_integer/1)

        Enum.reduce(neighbors, neighbor_map, fn neighbor, updated_neighbor_map ->
          updated_neighbor_map |> add_connection(node, neighbor) |> add_connection(neighbor, node)
        end)
    end)
  end

  defp add_connection(neighbor_map, from, to) do
    {_, updated_neighbor_map} =
      Map.get_and_update(neighbor_map, from, fn current_neighbors ->
        case current_neighbors do
          nil -> {current_neighbors, MapSet.new([to])}
          _ -> {current_neighbors, MapSet.put(current_neighbors, to)}
        end
      end)

    updated_neighbor_map
  end
end
