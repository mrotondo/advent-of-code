defmodule ElixirAoc.Y2026.D06 do
  alias ElixirAoc.Loader
  alias ElixirAoc.Vector2

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    neighbor_map = parse_neighbors(input)
    {coordinate_map, grid_size} = assign_coordinates(neighbor_map)

    IO.puts("Part 1: #{part_1(coordinate_map, grid_size)}")
    IO.puts("Part 2: #{inspect(part_2(coordinate_map, grid_size))}")
  end

  def part_1(coordinate_map, grid_size) do
    find_center(coordinate_map, grid_size)
  end

  def part_2(coordinate_map, grid_size) do
    pins = %{
      1 => %Vector2{x: 47, y: 30},
      2 => %Vector2{x: 29, y: 59},
      3 => %Vector2{x: 56, y: 35}
    }

    transformed_coordinate_map = transform_coordinates(coordinate_map, grid_size, pins)
    Map.fetch!(transformed_coordinate_map, 2026)
  end

  def transform_coordinates(coordinate_map, _grid_size, pins) do
    [{p1, p1_coords}, {p2, p2_coords}, _] = pins |> Map.to_list()
    first_to_second_pin_offset = Vector2.subtract(p2_coords, p1_coords)

    o1_coords = Map.fetch!(coordinate_map, p1)
    o2_coords = Map.fetch!(coordinate_map, p2)

    first_to_second_original_offset = Vector2.subtract(o2_coords, o1_coords)

    # Assume a square grid, which is the case in the test and real input
    # This also means we only need the offset between the first and second pins to calculate the transform

    # Wimp out and don't handle the case where we counted from the wrong side for x or y
    # because it happens not to be the case for our input
    # (Might need to do it for the test)

    flip = abs(first_to_second_pin_offset.x) == abs(first_to_second_original_offset.y)

    corrected_first_to_second_original_offset =
      if flip do
        %Vector2{x: first_to_second_original_offset.y, y: first_to_second_original_offset.x}
      else
        first_to_second_original_offset
      end

    x_coefficient = div(first_to_second_pin_offset.x, corrected_first_to_second_original_offset.x)
    y_coefficient = div(first_to_second_pin_offset.y, corrected_first_to_second_original_offset.y)

    flipped_o1_coords =
      if flip do
        %Vector2{x: o1_coords.y, y: o1_coords.x}
      else
        o1_coords
      end

    negated_o1_coords = %Vector2{
      x: flipped_o1_coords.x * x_coefficient,
      y: flipped_o1_coords.y * y_coefficient
    }

    translation = Vector2.subtract(p1_coords, negated_o1_coords)

    Map.new(coordinate_map, fn {node, coordinates} ->
      flipped_coordinates =
        if flip do
          %Vector2{x: coordinates.y, y: coordinates.x}
        else
          coordinates
        end

      negated_coordinates = %Vector2{
        x: flipped_coordinates.x * x_coefficient,
        y: flipped_coordinates.y * y_coefficient
      }

      translated_coordinates = Vector2.add(negated_coordinates, translation)

      {node, translated_coordinates}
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
    [first_neighbor | _] = MapSet.to_list(Map.get(neighbor_map, first_corner))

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
        coordinate_map_so_far,
        node_queue,
        coordinate_increment
      ) do
    case :queue.out(node_queue) do
      {{:value, node}, rest_of_queue} ->
        node_coordinates = Map.fetch!(coordinate_map_so_far, node)

        neighbors = Map.get(neighbor_map, node)

        {new_coordinate_map, new_node_queue} =
          case only_node_without_coordinates(coordinate_map_so_far, neighbors) do
            nil ->
              {coordinate_map_so_far, rest_of_queue}

            next ->
              {
                Map.put_new(
                  coordinate_map_so_far,
                  next,
                  Vector2.add(node_coordinates, coordinate_increment)
                ),
                :queue.in(next, rest_of_queue)
              }
          end

        sweep_edge_coordinates(
          neighbor_map,
          new_coordinate_map,
          new_node_queue,
          coordinate_increment
        )

      {:empty, _} ->
        coordinate_map_so_far
    end
  end

  def assign_edge_coordinates(neighbor_map, coordinate_map, current, coordinate_increment) do
    current_coordinate = Map.get(coordinate_map, current)

    if !current_coordinate do
      raise("Tried to continue edge assignment from node #{current} without coordinate")
    end

    edge_neighbors =
      neighbor_map
      |> Map.get(current)
      |> MapSet.to_list()
      |> Enum.filter(fn neighbor -> MapSet.size(Map.get(neighbor_map, neighbor)) in 2..3 end)

    next = only_node_without_coordinates(coordinate_map, edge_neighbors)

    new_coordinate_map =
      Map.put_new(coordinate_map, next, Vector2.add(current_coordinate, coordinate_increment))

    case MapSet.size(Map.get(neighbor_map, next)) do
      2 ->
        # reached a corner, return the edge
        new_coordinate_map

      3 ->
        # proceed along the edge
        assign_edge_coordinates(neighbor_map, new_coordinate_map, next, coordinate_increment)
    end
  end

  def only_node_without_coordinates(coordinate_map, nodes) do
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
    {_, updated_neighbor_map} =
      Map.get_and_update(neighbor_map, from, &add_neighbor(&1, to))

    updated_neighbor_map
  end

  defp add_neighbor(nil, new), do: {:add, MapSet.new([new])}
  defp add_neighbor(current, new), do: {:update, MapSet.put(current, new)}
end
