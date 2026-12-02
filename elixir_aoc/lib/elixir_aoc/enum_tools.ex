defmodule ElixirAoc.EnumTools do
  def take_n_by_frequency(enum, n) do
    enum
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_value, count} -> count end, :desc)
    |> Enum.take(n)
    |> Enum.map(fn {value, _count} -> value end)
  end
end
