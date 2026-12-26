defmodule ElixirAoc.Y2026.D07 do
  alias ElixirAoc.Loader
  alias ElixirAoc.Vector2

  @at_regex ~r/^([[:upper:]]*) is at ([[:digit:]]*),([[:digit:]]*)$/
  @from_regex ~r/^([[:upper:]]*) is ([+-][[:digit:]]*),([+-][[:digit:]]*) from ([[:upper:]]*)$/
  @between_regex ~r/^([[:upper:]]*) is between ([[:upper:]]*) and ([[:upper:]]*)$/

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    IO.puts("Part 1: #{inspect(part_1(input))}")
    IO.puts("Part 2: #{inspect(part_2(input))}")
  end

  def part_1(input) do
    input
    |> parse()
    |> coordinates("SHOVEL")
  end

  def part_2(_input) do
  end

  def coordinates(instructions, location) do
    resolved_coords =
      instructions
      |> Map.fetch!(location)
      |> Enum.map(&resolve(instructions, &1))

    if Enum.count(Enum.uniq(resolved_coords)) > 1 do
      raise "#{location} resolved to multiple different coords: #{inspect(resolved_coords)}"
    end

    hd(resolved_coords)
  end

  defp resolve(_instructions, {:at, x, y}), do: {x, y}

  defp resolve(instructions, {:from, other_location, x, y}) do
    Vector2.add(coordinates(instructions, other_location), {x, y})
  end

  defp resolve(instructions, {:between, location_a, location_b}) do
    location_a_coords = coordinates(instructions, location_a)
    location_b_coords = coordinates(instructions, location_b)

    difference = Vector2.subtract(location_b_coords, location_a_coords)

    Vector2.add(location_a_coords, Vector2.scale(difference, 0.5))
  end

  def parse(input) do
    lines = String.split(input, "\n", trim: true)

    Enum.reduce(lines, %{}, fn line, acc ->
      {location, description} =
        cond do
          captures =
              Regex.run(@at_regex, line, capture: :all_but_first) ->
            [location, x, y] = captures
            {location, {:at, String.to_integer(x), String.to_integer(y)}}

          captures =
              Regex.run(@from_regex, line, capture: :all_but_first) ->
            [location, x, y, other_location] = captures
            {location, {:from, other_location, String.to_integer(x), String.to_integer(y)}}

          captures =
              Regex.run(@between_regex, line, capture: :all_but_first) ->
            [location, other_location_a, other_location_b] = captures
            {location, {:between, other_location_a, other_location_b}}
        end

      add_description(acc, location, description)
    end)
  end

  defp add_description(instructions, location, description) do
    Map.update(instructions, location, [description], fn current -> current ++ [description] end)
  end
end
