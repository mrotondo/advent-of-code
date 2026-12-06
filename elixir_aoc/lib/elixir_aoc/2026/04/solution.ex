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
      chunks = barcode |> Enum.chunk_every(n)

      Enum.reduce_while(tl(chunks), hd(chunks), &reduce_chunk/2)
      |> Enum.member?("!")
      |> Kernel.not()
    end)
  end

  defp reduce_chunk(chunk, pattern) do
    match = check_chunk(chunk, pattern)

    case Enum.member?(match, "!") do
      true ->
        {:halt, match}

      false ->
        {:cont, match}
    end
  end

  defp check_chunk(chunk, pattern) do
    for {existing, i} <- pattern |> Enum.with_index() do
      case {existing, Enum.at(chunk, i, "?")} do
        {x, "?"} -> x
        {"?", x} -> x
        {x, x} -> x
        _ -> "!"
      end
    end
  end

  def part_2(input) do
    input
    |> Enum.reduce(&Enum.concat(&2, &1))
    |> minimum_instruction_length()
  end
end
