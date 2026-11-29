ExUnit.start()

defmodule String02Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  test "main prints the sum of the parsed numbers" do
    assert """
           Sum: 15
           """ == capture_io(fn -> Patina.String02.main() end)
  end
end
