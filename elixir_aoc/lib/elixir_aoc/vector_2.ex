defmodule ElixirAoc.Vector2 do
  alias __MODULE__

  defstruct x: 0, y: 0

  def add(%Vector2{x: x1, y: y1}, %Vector2{x: x2, y: y2}) do
    %Vector2{x: x1 + x2, y: y1 + y2}
  end

  def add({x1, y1}, {x2, y2}) do
    {x1 + x2, y1 + y2}
  end

  def subtract(%Vector2{x: x1, y: y1}, %Vector2{x: x2, y: y2}) do
    %Vector2{x: x1 - x2, y: y1 - y2}
  end

  def subtract({x1, y1}, {x2, y2}) do
    {x1 - x2, y1 - y2}
  end

  def scale({x, y}, s), do: {x * s, y * s}

  defimpl Inspect do
    def inspect(v, _opts) do
      "#Vector2<x: #{v.x}, y: #{v.y}>"
    end
  end
end
