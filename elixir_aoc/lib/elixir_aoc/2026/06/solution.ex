defmodule ElixirAoc.Y2026.D06 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    input
    |> parse_neighbors()
    |> find_center()
  end

  def part_2(_input) do
  end

  def find_center(neighbor_map) do
    two_corners =
      corners(neighbor_map)
      |> Enum.take(2)

    search_diagonally_until_intersect(neighbor_map, two_corners, MapSet.new(two_corners))
  end

  def search_diagonally_until_intersect(neighbor_map, nodes, seen_nodes) do
    if length(Enum.uniq(nodes)) == 1 do
      hd(nodes)
    else
      new_neighbors =
        Enum.map(nodes, fn node ->
          neighbors(neighbor_map, node)
          |> Enum.filter(fn neighbor -> neighbor not in seen_nodes end)
        end)

      diagonal_nodes =
        Enum.map(new_neighbors, fn neighbors ->
          [diagonal_node] =
            neighbor_map
            |> shared_neighbors(neighbors)
            |> MapSet.difference(seen_nodes)
            |> MapSet.to_list()

          diagonal_node
        end)

      flattened_new_neighbors = new_neighbors |> Enum.flat_map(&Function.identity/1)

      new_seen_nodes =
        seen_nodes
        |> MapSet.union(MapSet.new(flattened_new_neighbors))
        |> MapSet.union(MapSet.new(diagonal_nodes))

      search_diagonally_until_intersect(neighbor_map, diagonal_nodes, new_seen_nodes)
    end
  end

  def corners(neighbor_map) do
    neighbor_map
    |> Map.filter(fn {_, neighbors} -> MapSet.size(neighbors) == 2 end)
    |> Map.keys()
  end

  def neighbors(neighbor_map, node) do
    Map.get(neighbor_map, node)
  end

  def shared_neighbors(neighbor_map, nodes) do
    nodes
    |> Enum.map(&neighbors(neighbor_map, &1))
    |> Enum.reduce(&MapSet.intersection/2)
  end

  def parse_neighbors(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(%{}, fn
      line, neighbor_map ->
        [node | neighbors] = line |> String.split(["-", ","]) |> Enum.map(&String.to_integer/1)

        Enum.reduce(neighbors, neighbor_map, fn neighbor, updated_neighbor_map ->
          updated_neighbor_map |> connect(node, neighbor) |> connect(neighbor, node)
        end)
    end)
  end

  defp connect(neighbor_map, from, to) do
    {_, updated_neighbor_map} =
      Map.get_and_update(neighbor_map, from, &add_neighbor(&1, to))

    updated_neighbor_map
  end

  defp add_neighbor(nil, new), do: {:add, MapSet.new([new])}
  defp add_neighbor(current, new), do: {:update, MapSet.put(current, new)}
end
