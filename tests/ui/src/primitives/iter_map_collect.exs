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
    assert IterMapCollect.split_on_empty_pattern("ab") == ["", "a", "b", ""]
  end

  test "intersperse" do
    assert IterMapCollect.interspersed([]) == []
    assert IterMapCollect.interspersed([1]) == [1]
    assert IterMapCollect.interspersed([1, 2, 3]) == [1, 0, 2, 0, 3]
    assert IterMapCollect.interspersed_count([]) == 0
    assert IterMapCollect.interspersed_count([1, 2, 3]) == 5
  end

  test "intersperse strings and chars" do
    assert IterMapCollect.join_with_comma(["a", "b", "c"]) == "a, b, c"
    assert IterMapCollect.join_with_comma([]) == ""
    assert IterMapCollect.join_with_comma(["", ""]) == ", "
    assert IterMapCollect.spaced_chars("aą中😀") == "a ą 中 😀"
    assert IterMapCollect.spaced_chars("") == ""
  end

  test "intersperse with other adapters" do
    assert IterMapCollect.map_then_intersperse([1, 2, 3]) == [10, 0, 20, 0, 30]
    assert IterMapCollect.intersperse_then_map([1, 2, 3]) == [2, 1, 3, 1, 4]
    assert IterMapCollect.intersperse_twice([1, 2, 3]) == [1, 9, 0, 9, 2, 9, 0, 9, 3]
    assert IterMapCollect.intersperse_twice([1]) == [1]
    assert IterMapCollect.intersperse_without_inlining([1, 2, 3]) == [1, 0, 2, 0, 3]
    assert IterMapCollect.intersperse_without_inlining([]) == []
  end

  test "intersperse items that look like its state" do
    first = :"Elixir.Patina.Core.Iter.IntersperseNext.First"
    separator = :"Elixir.Patina.Core.Iter.IntersperseNext.Separator"

    assert IterMapCollect.intersperse_state_lookalike_atoms([first, separator, :x], separator) ==
             [first, separator, separator, separator, :x]

    assert IterMapCollect.intersperse_state_lookalike_atoms([:a, :b], first) == [:a, first, :b]

    assert IterMapCollect.intersperse_options([nil, {:some, nil}, 5]) ==
             [nil, {:some, nil}, {:some, nil}, {:some, nil}, 5]
  end

  test "intersperse is lazy, but looks one item ahead before a separator" do
    for {n, taken, mapped} <- [
          {0, [], []},
          {1, [1], [1]},
          {2, [1, 0], [1, 2]},
          {3, [1, 0, 2], [1, 2]}
        ] do
      Process.get_keys(true) |> Enum.each(&Process.delete/1)
      assert IterMapCollect.take_interspersed_and_log_mapped([1, 2, 3], n) == taken
      assert Enum.sort(Process.get_keys(true)) == mapped
    end
  end
end
