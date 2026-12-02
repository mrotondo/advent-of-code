alias ElixirAoc.Loader

sorted_counts =
  System.argv()
  |> Loader.input_arg()
  |> Loader.read_lines()
  |> Enum.map(&String.to_integer/1)
  |> Enum.frequencies()
  |> Enum.sort_by(fn {_id, count} -> count end, :desc)

ids = fn pairs -> Enum.map(pairs, fn {id, _count} -> id end) end

most_common = Enum.take(sorted_counts, 3)
IO.puts(Enum.product(ids.(most_common)))

least_common = Enum.take(sorted_counts, -3)
IO.puts(Enum.product(ids.(least_common)))
