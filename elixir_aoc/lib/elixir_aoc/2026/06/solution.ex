defmodule ElixirAoc.Y2026.D06 do
  alias ElixirAoc.Loader
  alias ElixirAoc.Vector2

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    neighbor_map = parse_neighbors(input)
    {coordinate_map, grid_size} = assign_coordinates(neighbor_map)

    IO.puts("Part 1: #{part_1(coordinate_map, grid_size)}")
    IO.puts("Part 2: #{inspect(part_2(coordinate_map))}")
  end

  def part_1(coordinate_map, grid_size) do
    find_center(coordinate_map, grid_size)
  end

  def part_2(coordinate_map) do
    pins = %{
      1 => %Vector2{x: 47, y: 30},
      2 => %Vector2{x: 29, y: 59},
      3 => %Vector2{x: 56, y: 35}
    }

    transformed_coordinate_map = transform_coordinates(coordinate_map, pins)
    Map.fetch!(transformed_coordinate_map, 2026)
  end

  def transform_coordinates(coordinate_map, pins) do
    {original_coords, transformed_coords} =
      pins
      |> Enum.map(fn {pinned_node, pinned_coords} ->
        node_coords = Map.fetch!(coordinate_map, pinned_node)

        {
          [node_coords.x, node_coords.y, 1],
          [pinned_coords.x, pinned_coords.y, 1]
        }
      end)
      |> Enum.unzip()

    transformed_matrix = Nx.tensor(transformed_coords) |> Nx.transpose()
    original_matrix = Nx.tensor(original_coords) |> Nx.transpose()
    transform = Nx.dot(transformed_matrix, Nx.LinAlg.invert(original_matrix))

    Map.new(coordinate_map, fn {node, coordinates} ->
      node_coords = Nx.tensor([coordinates.x, coordinates.y, 1]) |> Nx.transpose()

      [x, y, 1] =
        Nx.dot(transform, node_coords)
        |> Nx.transpose()
        |> Nx.round()
        |> Nx.as_type(:s32)
        |> Nx.to_list()

      {node, %Vector2{x: x, y: y}}
    end)
  end

  def find_center(coordinate_map, grid_size) do
    Map.fetch!(invert_map(coordinate_map), %Vector2{
      x: div(grid_size.x, 2),
      y: div(grid_size.y, 2)
    })
  end

  def invert_map(map) do
    Map.new(map, fn {k, v} -> {v, k} end)
  end

  def assign_coordinates(neighbor_map) do
    [first_corner | _] = corners(neighbor_map)
    [first_neighbor | _] = Map.fetch!(neighbor_map, first_corner) |> MapSet.to_list()

    seed_coordinate_map = %{
      first_corner => %Vector2{x: 0, y: 0},
      first_neighbor => %Vector2{x: 0, y: 1}
    }

    first_edge_coordinate_map =
      assign_edge_coordinates(neighbor_map, seed_coordinate_map, first_neighbor, %Vector2{
        x: 0,
        y: 1
      })

    coordinate_map =
      sweep_edge_coordinates(
        neighbor_map,
        first_edge_coordinate_map,
        :queue.from_list(Map.keys(first_edge_coordinate_map)),
        %Vector2{x: 1, y: 0}
      )

    y_edge_length = map_size(first_edge_coordinate_map)
    x_edge_length = div(map_size(coordinate_map), y_edge_length)

    {coordinate_map, %Vector2{x: x_edge_length, y: y_edge_length}}
  end

  def sweep_edge_coordinates(
        neighbor_map,
        coordinate_map,
        node_queue,
        coordinate_increment
      ) do
    case :queue.out(node_queue) do
      {:empty, _} ->
        coordinate_map

      {{:value, node}, rest_of_queue} ->
        neighbors = Map.fetch!(neighbor_map, node)

        {new_coordinate_map, new_node_queue} =
          case only_node_without_coordinates(neighbors, coordinate_map) do
            nil ->
              # hit the far edge of the grid, nothing to enqueue
              {coordinate_map, rest_of_queue}

            next_node ->
              {
                add_neighbor_coordinates(coordinate_map, node, next_node, coordinate_increment),
                :queue.in(next_node, rest_of_queue)
              }
          end

        sweep_edge_coordinates(
          neighbor_map,
          new_coordinate_map,
          new_node_queue,
          coordinate_increment
        )
    end
  end

  def assign_edge_coordinates(neighbor_map, coordinate_map, current, coordinate_increment) do
    next_edge_node =
      neighbor_map
      |> Map.fetch!(current)
      |> Enum.filter(fn neighbor -> MapSet.size(Map.fetch!(neighbor_map, neighbor)) in 2..3 end)
      |> only_node_without_coordinates(coordinate_map)

    new_coordinate_map =
      add_neighbor_coordinates(coordinate_map, current, next_edge_node, coordinate_increment)

    case MapSet.size(Map.fetch!(neighbor_map, next_edge_node)) do
      2 ->
        # reached a corner, stop & return the edge
        new_coordinate_map

      3 ->
        # proceed along the edge
        assign_edge_coordinates(
          neighbor_map,
          new_coordinate_map,
          next_edge_node,
          coordinate_increment
        )
    end
  end

  defp add_neighbor_coordinates(coordinate_map, node, neighbor, coordinate_increment) do
    neighbor_coordinates =
      coordinate_map
      |> Map.fetch!(node)
      |> Vector2.add(coordinate_increment)

    Map.put_new(coordinate_map, neighbor, neighbor_coordinates)
  end

  def only_node_without_coordinates(nodes, coordinate_map) do
    case Enum.reject(nodes, fn n -> Map.has_key?(coordinate_map, n) end) do
      [] ->
        nil

      [node] ->
        node

      too_many_nodes ->
        raise("More than one node (#{inspect(too_many_nodes)}) found without coordinates")
    end
  end

  def corners(neighbor_map) do
    neighbor_map
    |> Map.filter(fn {_, neighbors} -> MapSet.size(neighbors) == 2 end)
    |> Map.keys()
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
    Map.update(neighbor_map, from, MapSet.new([to]), fn neighbors -> MapSet.put(neighbors, to) end)
  end
end
