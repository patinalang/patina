ExUnit.start()

defmodule Guard01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.Guard01.Temperature

  test "main selects the guarded enum arm" do
    assert """
           35C is above 30 Celsius
           """ == capture_io(fn -> Patina.Guard01.main() end)
  end

  test "conflicting payload variants preserve the first transparent shape" do
    assert {35, {Temperature.Fahrenheit, 95}} == Patina.Guard01.temperatures()
  end
end
