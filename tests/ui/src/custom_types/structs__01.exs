ExUnit.start()

defmodule Structs01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.Structs01.Person
  alias Patina.Structs01.Point
  alias Patina.Structs01.Pair
  alias Patina.Structs01.Rectangle

  test "main debug-prints Person struct" do
    assert capture_io(fn -> Patina.Structs01.main() end) =~ ~S"""
           {'Elixir.Patina.Structs01.Person',<<"Peter">>,27}
           """
  end

  test "main prints println! output" do
    assert capture_io(fn -> Patina.Structs01.main() end) =~ ~S"""
           point coordinates: (5.2, 0.4)
           second point: (10.3, 0.2)
           pair contains 1 and 0.1
           pair contains 1 and 0.1
           """
  end
end
