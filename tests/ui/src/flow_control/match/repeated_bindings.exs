ExUnit.start()

defmodule RepeatedBindingsTest do
  use ExUnit.Case

  alias Patina.RepeatedBindings, as: R

  test "a repeated name requires equal values" do
    assert R.pair({7, 7}) == 7
    assert R.pair({7, 8}) == -1
  end

  test "each alternative binds independently" do
    assert R.exhaustive({7, 8}) == 8
  end

  test "binary segments can repeat bindings" do
    assert R.bytes(<<7, 7>>) == 7
    assert R.bytes(<<7, 8>>) == -1
  end

  test "a list can start with a copy of its tail" do
    assert R.head_equals_tail([[1, 2], 1, 2])
    refute R.head_equals_tail([[1], 1, 2])
  end
end
