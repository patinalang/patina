ExUnit.start()

defmodule EnumUse01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.EnumUse01.Role
  alias Patina.EnumUse01.Stage

  test "main matches imported enum variants" do
    assert """
           Beginners are starting their learning journey!
           Students are acquiring knowledge!
           """ == capture_io(fn -> Patina.EnumUse01.main() end)
  end

  test "importing unit variants does not emit enum modules" do
    assert {:error, :nofile} = Code.ensure_loaded(Stage)
    assert {:error, :nofile} = Code.ensure_loaded(Role)
  end
end
