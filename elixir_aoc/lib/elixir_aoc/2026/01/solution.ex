defmodule ElixirAoc.Y2026.D01 do
  alias ElixirAoc.Loader
  alias ElixirAoc.EnumTools

  defp load_ids do
    System.argv()
    |> Loader.input_arg()
    |> Loader.read_lines()
    |> Enum.map(&String.to_integer/1)
  end

  def part_1 do
    IO.puts(Enum.product(EnumTools.take_n_by_frequency(load_ids(), 3)))
  end

  def part_2 do
    IO.puts(Enum.product(EnumTools.take_n_by_frequency(load_ids(), -3)))
  end
end
