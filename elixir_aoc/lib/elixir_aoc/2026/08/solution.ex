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
    |> generate_password(1)
  end

  def part_2(_input) do
  end

  def generate_password({acc, start, length}, n) do
    if String.length(acc) > start + length do
      String.slice(acc, start - 1, length)
    else
      acc = acc <> String.reverse(String.slice(acc, n - 1, n))
      generate_password({acc, start, length}, n + 1)
    end
  end

  def parse(input) do
    lines = String.split(input, "\n", trim: true)

    [
      "Seed: " <> seed,
      "Password start: " <> password_start,
      "Password length: " <> password_length
    ] = lines

    {seed, String.to_integer(password_start), String.to_integer(password_length)}
  end
end
