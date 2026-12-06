ExUnit.start()

defmodule ForStrMatchContextTest do
  use ExUnit.Case

  @mixed "aą中😀"

  test "folded loop sums the chars" do
    assert Patina.ForStrMatchContext.sum_chars(@mixed) == Enum.sum(String.to_charlist(@mixed))
    assert Patina.ForStrMatchContext.sum_chars("") == 0
  end

  test "loop with a non-inlined iterator sums the same" do
    assert Patina.ForStrMatchContext.sum_chars_not_inlined(@mixed) ==
             Patina.ForStrMatchContext.sum_chars(@mixed)
  end
end
