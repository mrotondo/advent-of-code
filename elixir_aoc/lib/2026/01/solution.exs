alias ElixirAoc.Loader
alias ElixirAoc.EnumTools

ids =
  System.argv()
  |> Loader.input_arg()
  |> Loader.read_lines()
  |> Enum.map(&String.to_integer/1)

IO.puts(Enum.product(EnumTools.take_n_by_frequency(ids, 3)))
IO.puts(Enum.product(EnumTools.take_n_by_frequency(ids, -3)))
