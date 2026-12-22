defmodule ElixirAoc.Y2026.D06Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D06

  test "part 1" do
    input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    assert D06.part_1(input) == 6
  end

  describe "search_diagonally_until_intersect" do
    @neighbor_map %{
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

    test "base case" do
      assert D06.search_diagonally_until_intersect(
               @neighbor_map,
               [6, 6],
               MapSet.new([4, 9, 1, 6, 5, 8, 7])
             ) == 6
    end

    test "recursion" do
      assert D06.search_diagonally_until_intersect(
               @neighbor_map,
               [4, 7],
               MapSet.new([4, 7])
             ) == 6
    end
  end

  test "shared_neighbors" do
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

    assert D06.shared_neighbors(neighbor_map, [8, 5]) == MapSet.new([6, 7])
    assert D06.shared_neighbors(neighbor_map, [1, 5]) == MapSet.new([6])
    assert D06.shared_neighbors(neighbor_map, [4, 7]) == MapSet.new([])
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
