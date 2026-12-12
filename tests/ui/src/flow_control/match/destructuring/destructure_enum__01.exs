ExUnit.start()

defmodule DestructureEnum01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.DestructureEnum01.Color

  test "main destructures the RGB enum variant" do
    assert """
           What color is it?
           Red: 122, green: 17, and blue: 40!
           """ == capture_io(fn -> Patina.DestructureEnum01.main() end)
  end
end
