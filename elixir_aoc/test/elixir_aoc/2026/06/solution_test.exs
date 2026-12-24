defmodule ElixirAoc.Y2026.D06Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D06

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
    coordinates_to_nodes_map = D06.invert_map(coordinate_map)

    assert D06.find_center(coordinates_to_nodes_map, grid_size) == 6
  end

  test "part 2" do
    _input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    # assert D06.part_2() == {12, 22}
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
