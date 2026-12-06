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

    tasks =
      for first_vertex = %Vector2{x: x, y: y} <- vertex_positions,
          x < grid.size.x - 1,
          y < grid.size.y - 1 do
        Task.async(fn ->
          count_squares_with_first_vertex(vertex_positions, first_vertex, count_rotations)
        end)
      end

    counts = Task.await_many(tasks)

    Enum.sum(counts)
  end

  defp count_squares_with_first_vertex(vertex_positions, first_vertex, count_rotations) do
    second_vertices =
      case count_rotations do
        false ->
          Enum.filter(vertex_positions, fn %Vector2{x: x, y: y} ->
            x > first_vertex.x and y == first_vertex.y
          end)

        true ->
          Enum.filter(vertex_positions, fn %Vector2{x: x, y: y} ->
            x > first_vertex.x and y >= first_vertex.y and
              not (x == first_vertex.x and y == first_vertex.y)
          end)
      end

    Enum.count(second_vertices, fn second_vertex ->
      is_square(vertex_positions, first_vertex, second_vertex)
    end)
  end

  defp is_square(vertex_positions, first_vertex, second_vertex) do
    first_edge = Vector2.subtract(second_vertex, first_vertex)
    third_vertex = Vector2.add(second_vertex, %Vector2{x: -first_edge.y, y: first_edge.x})
    fourth_vertex = Vector2.add(third_vertex, %Vector2{x: -first_edge.x, y: -first_edge.y})
    vertices_to_check = [third_vertex, fourth_vertex]
    Enum.all?(vertices_to_check, &Enum.member?(vertex_positions, &1))
  end
end
