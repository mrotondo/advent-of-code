defmodule ElixirAoc.Loader do
  def input_arg(argv) do
    {parsed_args, _remaining_args, _invalid_args} =
      OptionParser.parse(argv, strict: [input: :string])

    Keyword.fetch!(parsed_args, :input)
  end

  def read_lines(path) do
    path
    |> File.read!()
    |> String.split("\n", trim: true)
  end
end
