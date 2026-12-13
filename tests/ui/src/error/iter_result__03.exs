ExUnit.start()

defmodule IterResult03Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  test "main prints the first parse error from collecting into a Result" do
    assert """
           Results: {error,'Elixir.Patina.Core.Int.ParseIntError'}
           """ == capture_io(fn -> Patina.IterResult03.main() end)
  end
end
