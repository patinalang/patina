ExUnit.start()

defmodule Enum01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.Enum01.WebEvent

  test "main destructures every enum variant" do
    assert """
           pressed '120'.
           pasted "my text".
           clicked at x=20, y=80.
           page loaded
           page unloaded
           """ == capture_io(fn -> Patina.Enum01.main() end)
  end
end
