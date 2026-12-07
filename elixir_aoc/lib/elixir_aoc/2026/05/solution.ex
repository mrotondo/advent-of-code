defmodule ElixirAoc.Y2026.D05 do
  alias ElixirAoc.Loader

  def run do
    input =
      System.argv() |> Loader.input_arg() |> File.read!()

    IO.puts("Part 1: #{part_1(input)}")
    IO.puts("Part 2: #{part_2(input)}")
  end

  def part_1(input) do
    input
    |> parse_buttons()
    |> press_all_buttons_n_times(0, 3)
    |> MapSet.new()
    |> Enum.sum()
  end

  def part_2(input) do
    input
    |> parse_buttons()
    |> press_all_buttons_exhaustively([0], MapSet.new())
    |> Enum.sum()
  end

  def press_all_buttons_n_times(_, _, 0), do: []

  def press_all_buttons_n_times(buttons, value, times) do
    buttons
    |> Enum.flat_map(fn button ->
      new_value = press_button(button, value)
      [new_value | press_all_buttons_n_times(buttons, new_value, times - 1)]
    end)
  end

  def press_all_buttons_exhaustively(_, [], seen_values), do: seen_values

  def press_all_buttons_exhaustively(buttons, value_queue, seen_values) do
    [value | rest] = value_queue

    generated_values =
      buttons
      |> Enum.map(&press_button(&1, value))
      |> Enum.filter(fn x -> x not in seen_values and x <= 9999 end)

    new_value_queue = Enum.concat(rest, generated_values)
    new_seen_values = MapSet.union(seen_values, MapSet.new([value | generated_values]))
    press_all_buttons_exhaustively(buttons, new_value_queue, new_seen_values)
  end

  def press_button({:append, operand}, value) do
    # only works if operand is less than 10, which is always true in our example and input
    value * 10 + operand
  end

  def press_button({:multiply, operand}, value) do
    value * operand
  end

  def press_button({:divide, operand}, value) do
    div(value, operand)
  end

  def press_button({:replace, from, to}, value) do
    value
    |> Integer.to_string()
    |> String.replace(Integer.to_string(from), Integer.to_string(to))
    |> String.to_integer()
  end

  def press_button({:oct}, value) do
    value
    |> Integer.to_string(8)
    |> String.to_integer()
  end

  def press_button({:bksp}, value) do
    div(value, 10)
  end

  def parse_buttons(input) do
    input
    |> String.replace(["[", "]"], "")
    |> String.split(" ")
    |> Enum.map(&parse_button/1)
  end

  def parse_button(button) do
    cond do
      captures = Regex.run(~r/^([[:digit:]])$/, button, capture: :all_but_first) ->
        [digit] = captures
        {:append, String.to_integer(digit)}

      captures = Regex.run(~r/^\*([[:digit:]])$/, button, capture: :all_but_first) ->
        [digit] = captures
        {:multiply, String.to_integer(digit)}

      captures = Regex.run(~r/^\/([[:digit:]])$/, button, capture: :all_but_first) ->
        [digit] = captures
        {:divide, String.to_integer(digit)}

      captures = Regex.run(~r/^([[:digit:]])->([[:digit:]])$/, button, capture: :all_but_first) ->
        [from, to] = captures
        {:replace, String.to_integer(from), String.to_integer(to)}

      true ->
        {String.to_atom(button)}
    end
  end
end
