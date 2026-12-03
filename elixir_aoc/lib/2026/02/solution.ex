defmodule ElixirAoc.Y2026.D02 do
  alias ElixirAoc.Loader

  @indices %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}
  @pattern_length map_size(@indices)

  def part_1 do
    load_program()
    |> total_distance()
    |> IO.puts()
  end

  def part_2 do
    load_program()
    |> take_longest_steps(0)
    |> total_distance()
    |> IO.puts()
  end

  defp load_program do
    File.read!(Loader.input_arg(System.argv()))
    |> String.graphemes()
    |> Enum.map(&Map.fetch!(@indices, &1))
  end

  defp distance(same, same), do: @pattern_length

  defp distance(from, to) do
    Integer.mod(to - from, @pattern_length)
  end

  defp total_distance(program) do
    [0 | program]
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.sum_by(fn [from, to] -> distance(from, to) end)
  end

  defp take_longest_steps([], _current), do: []

  defp take_longest_steps(steps, current) do
    [longest_step | remaining_steps] = Enum.sort_by(steps, &distance(current, &1), :desc)
    [longest_step | take_longest_steps(remaining_steps, longest_step)]
  end
end
