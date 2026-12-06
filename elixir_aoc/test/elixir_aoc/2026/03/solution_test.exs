defmodule ElixirAoc.Y2026.D03Test do
  use ExUnit.Case, async: true
  alias ElixirAoc.Y2026.D03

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
      assert D03.part_1(input) == 1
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
      assert D03.part_1(input) == 2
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

    assert D03.part_1(input) == 5
  end

  test "part 1: 30-square input" do
    input = """
    #####
    #####
    #####
    #####
    #####
    """

    assert D03.part_1(input) == 30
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
      assert D03.part_2(input) == 1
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
      assert D03.part_2(input) == 6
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

    assert D03.part_2(input) == 5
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

    assert D03.part_2(input) == 196
  end
end
