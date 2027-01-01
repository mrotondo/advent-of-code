defmodule ElixirAoc.Y2026.D08 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    IO.puts("Part 1: #{inspect(part_1(input))}")
    IO.puts("Part 2: #{inspect(part_2(input))}")
  end

  def part_1(input) do
    input
    |> parse()
    |> generate_password()
  end

  def part_2(input) do
    {seed, start, length} = parse(input)
    start = start + 100_000_000_000_000
    generate_password({seed, start, length})
  end

  def find_character(seed, i) when i < byte_size(seed), do: binary_part(seed, i, 1)

  def find_character(seed, i) do
    position_in_extension = i - byte_size(seed)
    n = triangular_numbers_to_reach(1 + position_in_extension)
    start_of_containing_extension_segment = triangular_number(n - 1)

    position_in_containing_extension_segment =
      position_in_extension - start_of_containing_extension_segment

    start_of_source_span = n - 1
    end_of_source_span = start_of_source_span + n

    position_in_source_span =
      end_of_source_span - 1 - position_in_containing_extension_segment

    find_character(seed, position_in_source_span)
  end

  def triangular_number(n) do
    div(n * (n + 1), 2)
  end

  def triangular_numbers_to_reach(x) do
    ceil((:math.sqrt(8 * x + 1) - 1) / 2)
  end

  def generate_password({seed, start, length}) do
    Enum.map_join((start - 1)..(start + length - 2), &find_character(seed, &1))
  end

  def parse(input) do
    [
      "Seed: " <> seed,
      "Password start: " <> password_start,
      "Password length: " <> password_length
    ] = String.split(input, "\n", trim: true)

    {seed, String.to_integer(password_start), String.to_integer(password_length)}
  end
end
