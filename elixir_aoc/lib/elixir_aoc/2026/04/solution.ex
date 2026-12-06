defmodule ElixirAoc.Y2026.D04 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> Loader.read_lines() |> Enum.map(&String.graphemes/1)

    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    Enum.sum_by(input, &minimum_instruction_length/1)
  end

  def part_2(input) do
    input
    |> Enum.concat()
    |> minimum_instruction_length()
  end

  def minimum_instruction_length(barcode) do
    Enum.find(1..length(barcode), fn n ->
      chunks = barcode |> Enum.chunk_every(n, n, Stream.cycle(["?"]))

      merged_chunk =
        Enum.reduce_while(tl(chunks), hd(chunks), &reduce_chunk/2)

      "!" not in merged_chunk
    end)
  end

  defp reduce_chunk(chunk, pattern) do
    merged = merge_chunk(chunk, pattern)

    if Enum.member?(merged, "!") do
      {:halt, merged}
    else
      {:cont, merged}
    end
  end

  # Requires that chunk & pattern are the same length. This is achieved by Enum.chunk_every/4 above
  defp merge_chunk(chunk, pattern) do
    Enum.zip_with([chunk, pattern], &merge_instruction/1)
  end

  defp merge_instruction([x, "?"]), do: x
  defp merge_instruction(["?", x]), do: x
  defp merge_instruction([x, x]), do: x
  defp merge_instruction([_x, _y]), do: "!"
end
