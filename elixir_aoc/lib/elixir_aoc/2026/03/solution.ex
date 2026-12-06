defmodule ElixirAoc.Y2026.D03 do
  alias ElixirAoc.Loader
  alias ElixirAoc.Grid
  alias ElixirAoc.Vector2

  def run do
    grid = load_grid()
    IO.puts("Part 1: #{part_1(grid)}")
    IO.puts("Part 2: #{part_2(grid)}")
  end

  def part_1(grid) do
    count_squares(grid, false)
  end

  def part_2(grid) do
    count_squares(grid, true)
  end

  defp load_grid() do
    lines =
      System.argv()
      |> Loader.input_arg()
      |> File.read!()

    Grid.from_string(lines)
  end

  defp count_squares(grid, count_rotations) do
    all_positions =
      for x <- 0..(grid.size.x - 1), y <- 0..(grid.size.y - 1) do
        %Vector2{x: x, y: y}
      end

    vertex_positions = Enum.filter(all_positions, fn p -> Grid.at(grid, p) == "#" end)

    counts =
      for first_vertex = %Vector2{x: x, y: y} <- vertex_positions,
          x < grid.size.x - 1,
          y < grid.size.y - 1 do
        count_squares_with_first_vertex(grid, first_vertex, count_rotations)
      end

    Enum.sum(counts)
  end

  defp count_squares_with_first_vertex(grid, first_vertex, count_rotations) do
    squares_with_side_lengths =
      for side_length <- 1..grid.size.x do
        count_squares_with_first_vertex_and_side_length(
          grid,
          first_vertex,
          side_length,
          count_rotations
        )
      end

    Enum.sum(squares_with_side_lengths)
  end

  defp count_squares_with_first_vertex_and_side_length(
         grid,
         first_vertex,
         side_length,
         count_rotations
       ) do
    rotation_amounts =
      case count_rotations do
        false -> [0]
        true -> 0..(side_length - 1)
      end

    square_checks =
      for rotation_amount <- rotation_amounts do
        corners = [
          first_vertex,
          Vector2.add(first_vertex, %Vector2{
            x: side_length - rotation_amount,
            y: rotation_amount
          }),
          Vector2.add(first_vertex, %Vector2{
            x: side_length - rotation_amount,
            y: rotation_amount
          }),
          Vector2.add(first_vertex, %Vector2{
            x: side_length - rotation_amount * 2,
            y: side_length
          }),
          Vector2.add(first_vertex, %Vector2{
            x: -rotation_amount,
            y: side_length - rotation_amount
          })
        ]

        corner_cells = Enum.map(corners, fn p -> Grid.at(grid, p, ".") end)

        Enum.all?(corner_cells, fn x -> x == "#" end)
      end

    Enum.count(square_checks, fn x -> x end)
  end
end
