ExUnit.start()

defmodule IterMapCollectTest do
  use ExUnit.Case

  alias Patina.IterMapCollect

  test "map and collect into a list" do
    assert IterMapCollect.doubled([1, 2, 3]) == [2, 4, 6]
    assert IterMapCollect.doubled([]) == []
    assert IterMapCollect.chained([1, 2]) == [20, 30]
    assert IterMapCollect.range_squares(4) == [0, 1, 4, 9]
  end

  test "collect chars" do
    assert IterMapCollect.chars_to_list("aż") == [?a, ?ż]
    assert IterMapCollect.chars_to_list("") == []
    assert IterMapCollect.spaces_to_dashes("a ż\tb") == "a-ż-b"
  end

  test "collect strings into a string" do
    assert IterMapCollect.join(["ab", "", "ć"]) == "abć"
    assert IterMapCollect.join([]) == ""
  end

  test "collect into a map" do
    assert IterMapCollect.to_map([2, 3, 2]) == %{2 => 4, 3 => 9}
  end

  test "count through map" do
    assert IterMapCollect.mapped_count([5, 6, 7]) == 3
  end

  test "split on an empty pattern" do
    assert IterMapCollect.split_empty("ab") == ["", "a", "b", ""]
  end
end
