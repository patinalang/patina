ExUnit.start()

defmodule Parameters02Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias Patina.Parameters02.MathOp

  test "an enum with only unit variants and no methods emits no module" do
    assert {:error, :nofile} = Code.ensure_loaded(MathOp)
  end

  test "main calls local function references" do
    assert """
           3 op 5 = 8
           """ == capture_io(fn -> Patina.Parameters02.main() end)
  end
end
