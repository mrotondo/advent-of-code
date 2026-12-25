defmodule ElixirAoc.Y2026.D06Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D06

  @input """
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  """

  setup do
    neighbor_map = @input |> D06.parse_neighbors()
    {coordinate_map, grid_size} = D06.assign_coordinates(neighbor_map)

    %{neighbor_map: neighbor_map, coordinate_map: coordinate_map, grid_size: grid_size}
  end

  test "find_center", %{coordinate_map: coordinate_map, grid_size: grid_size} do
    assert D06.find_center(coordinate_map, grid_size) == 6
  end

  test "transform_coordinates", %{coordinate_map: coordinate_map} do
    pins = %{1 => {11, 20}, 2 => {10, 22}, 3 => {12, 20}}

    transformed_coordinate =
      coordinate_map
      |> D06.transform_coordinates(pins)
      |> Map.get(7)

    assert transformed_coordinate == {12, 22}
  end

  test "corners", %{neighbor_map: neighbor_map} do
    assert Enum.sort(D06.corners(neighbor_map)) == [2, 3, 4, 7]
  end

  test "parse_neighbors" do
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

    assert D06.parse_neighbors(@input) == expected_output
  end
end
