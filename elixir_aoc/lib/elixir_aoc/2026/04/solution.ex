defmodule ElixirAoc.Y2026.D04 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> Loader.read_lines() |> Enum.map(&String.graphemes/1)

    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    for barcode <- input do
      minimum_instruction_length(barcode)
    end
    |> Enum.sum()
  end

  def minimum_instruction_length(barcode) do
    Enum.find(1..length(barcode), fn n ->
      barcode
      |> Enum.chunk_every(n)
      |> Enum.reduce(&check_chunk/2)
      |> Enum.any?(fn x -> x == "!" end)
      |> Kernel.not()
    end)
  end

  defp check_chunk(chunk, pattern) do
    for {existing, i} <- pattern |> Enum.with_index() do
      case {_existing, _new} = {existing, Enum.at(chunk, i, "?")} do
        {x, "?"} -> x
        {"?", x} -> x
        {x, x} -> x
        {_x, _y} -> "!"
      end
    end
  end

  def part_2(input) do
    input
    |> Enum.reduce(&Enum.concat(&2, &1))
    |> minimum_instruction_length()
  end
end
