ExUnit.start()

defmodule Result01Test do
  use ExUnit.Case
  import ExUnit.CaptureIO

  test "main prints the product and panics when unwrapping a failed parse" do
    assert """
           double is 20
           """ ==
             capture_io(fn ->
               assert_raise Patina.Core.Panic,
                            "called `Result::unwrap()` on an `Err` value",
                            &Patina.Result01.main/0
             end)
  end
end
