defmodule ElixirAoc.Y2026.D03Test do
  use ExUnit.Case
  alias ElixirAoc.Y2026.D03
  alias ElixirAoc.Grid

  test "part 1: 1-square inputs" do
    inputs = [
      """
      #...#
      .....
      .....
      .....
      #...#
      """,
      """
      .#..#
      .....
      .....
      .#..#
      .....
      """,
      """
      .....
      .....
      .##..
      .##..
      .....
      """,
      """
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """
    ]

    for input <- inputs do
      grid = Grid.from_string(input)

      assert D03.part_1(grid) == 1
    end
  end

  test "part 1: 2-square inputs" do
    inputs = [
      """
      #..#
      .##.
      .##.
      #..#
      """,
      """
      #...#
      .....
      ..#.#
      .....
      #.#.#
      """,
      """
      #...#..
      .......
      ..#...#
      .......
      #...#..
      .......
      ..#...#
      """,
      """
      .##..
      .##.#
      .....
      #.##.
      ..##.
      """
    ]

    for input <- inputs do
      grid = Grid.from_string(input)

      assert D03.part_1(grid) == 2
    end
  end

  test "part 1: 5-square input" do
    input = """
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """

    grid = Grid.from_string(input)

    assert D03.part_1(grid) == 5
  end

  test "part 1: 30-square input" do
    input = """
    #####
    #####
    #####
    #####
    #####
    """

    grid = Grid.from_string(input)

    assert D03.part_1(grid) == 30
  end

  test "part 2: 1-square inputs" do
    inputs = [
      """
      #...#
      .....
      .....
      .....
      #...#
      """,
      """
      .#...
      ....#
      .....
      #....
      ...#.
      """,
      """
      ..#..
      .....
      #...#
      .....
      ..#..
      """,
      """
      ....#..
      .......
      #......
      .......
      ......#
      .......
      ..#....
      """
    ]

    for input <- inputs do
      grid = Grid.from_string(input)

      assert D03.part_2(grid) == 1
    end
  end

  test "part 2: 6-square inputs" do
    inputs = [
      """
      #..#..#
      .......
      .......
      #..#..#
      .......
      .......
      #..#..#
      """,
      """
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
      """
    ]

    for input <- inputs do
      grid = Grid.from_string(input)

      assert D03.part_2(grid) == 6
    end
  end

  test "part 2: 5-square input" do
    input = """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """

    grid = Grid.from_string(input)

    assert D03.part_2(grid) == 5
  end

  test "part 2: 196-square input" do
    input = """
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    """

    grid = Grid.from_string(input)

    assert D03.part_2(grid) == 196
  end
end
