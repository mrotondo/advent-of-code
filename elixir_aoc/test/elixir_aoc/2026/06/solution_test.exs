defmodule ElixirAoc.Y2026.D06Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D06
  alias ElixirAoc.Vector2

  test "find_center" do
    input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    neighbor_map = D06.parse_neighbors(input)
    {coordinate_map, grid_size} = D06.assign_coordinates(neighbor_map)

    assert D06.find_center(coordinate_map, grid_size) == 6
  end

  test "transform_coordinates" do
    input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    neighbor_map = D06.parse_neighbors(input)
    {coordinate_map, grid_size} = D06.assign_coordinates(neighbor_map)

    pins = %{
      1 => %Vector2{x: 11, y: 20},
      2 => %Vector2{x: 10, y: 22},
      3 => %Vector2{x: 12, y: 20}
    }

    transformed_coordinate =
      coordinate_map
      |> D06.transform_coordinates(grid_size, pins)
      |> Map.get(7)

    assert transformed_coordinate == %Vector2{x: 12, y: 22}
  end

  test "corners" do
    neighbor_map = %{
      1 => MapSet.new([3, 4, 6]),
      2 => MapSet.new([5, 9]),
      3 => MapSet.new([1, 8]),
      4 => MapSet.new([1, 9]),
      5 => MapSet.new([2, 6, 7]),
      6 => MapSet.new([1, 5, 8, 9]),
      7 => MapSet.new([5, 8]),
      8 => MapSet.new([3, 6, 7]),
      9 => MapSet.new([2, 4, 6])
    }

    assert D06.corners(neighbor_map) == [2, 3, 4, 7]
  end

  test "parse_neighbors" do
    input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    expected_output = %{
      1 => MapSet.new([3, 4, 6]),
      2 => MapSet.new([5, 9]),
      3 => MapSet.new([1, 8]),
      4 => MapSet.new([1, 9]),
      5 => MapSet.new([2, 6, 7]),
      6 => MapSet.new([1, 5, 8, 9]),
      7 => MapSet.new([5, 8]),
      8 => MapSet.new([3, 6, 7]),
      9 => MapSet.new([2, 4, 6])
    }

    assert D06.parse_neighbors(input) == expected_output
  end
end
