defmodule ElixirAoc.Vector2 do
  alias __MODULE__

  defstruct x: 0, y: 0

  def add(%Vector2{x: x1, y: y1}, %Vector2{x: x2, y: y2}) do
    %Vector2{x: x1 + x2, y: y1 + y2}
  end

  def subtract(%Vector2{x: x1, y: y1}, %Vector2{x: x2, y: y2}) do
    %Vector2{x: x1 - x2, y: y1 - y2}
  end
end

defimpl Inspect, for: ElixirAoc.Vector2 do
  def inspect(v, _opts) do
    "Vec2{#{v.x}, #{v.y}}"
  end
end
