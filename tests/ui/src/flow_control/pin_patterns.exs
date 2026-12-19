ExUnit.start()

defmodule PinPatternsTest do
  use ExUnit.Case

  alias Patina.PinPatterns
  alias Patina.PinPatterns.Key

  test "pin patterns select match and mismatch paths" do
    assert PinPatterns.match_pin(7, 7)
    refute PinPatterns.match_pin(7, 8)
    assert PinPatterns.if_let_pin(7, 7)
    refute PinPatterns.if_let_pin(7, 8)
    assert PinPatterns.while_let_pin(7, 7) == 18
    assert PinPatterns.while_let_pin(7, 8) == 7
    assert PinPatterns.let_else_pin(7, 7)
    refute PinPatterns.let_else_pin(7, 8)
  end

  test "pins compose with or, map, and alias patterns" do
    assert PinPatterns.or_pin(7, 7, 8)
    assert PinPatterns.or_pin(8, 7, 8)
    refute PinPatterns.or_pin(9, 7, 8)
    assert PinPatterns.map_value_pin(%{"key" => 7}, 7)
    refute PinPatterns.map_value_pin(%{"key" => 8}, 7)
    assert PinPatterns.alias_pin(7, 7) == 7
    assert PinPatterns.alias_pin(8, 7) == -1
  end

  test "closures and loop helpers capture the current pinned value" do
    assert PinPatterns.closure_pin(7, 7)
    refute PinPatterns.closure_pin(7, 8)
    assert PinPatterns.mutable_closure_pin(8, 7)
    refute PinPatterns.mutable_closure_pin(7, 7)
    assert PinPatterns.loop_rebound_pin(4) == 4
  end

  test "pins work with guards and pat macro fragments" do
    assert PinPatterns.guarded_pin(7, 7, true)
    refute PinPatterns.guarded_pin(7, 7, false)
    assert PinPatterns.macro_pin(7, 7)
    refute PinPatterns.macro_pin(8, 7)
  end

  test "^self matches the method receiver" do
    key = {Key, "ab", 2}
    assert Key.matches(key, key)
    refute Key.matches(key, {Key, "cd", 2})
  end

  test "a binary segment size can read a field of ^self" do
    key = {Key, "ab", 2}
    assert Key.prefix(key, "wxyz") == "wx"
    assert Key.prefix(key, "w") == ""
  end

  test "map keys can read fields of pinned structs and tuples" do
    key = {Key, "ab", 2}
    assert PinPatterns.map_key_field_pin(%{"ab" => 7}, key) == 7
    assert PinPatterns.map_key_field_pin(%{"cd" => 7}, key) == -1
    assert PinPatterns.map_key_tuple_field_pin(%{1 => 7, 2 => 8}, {1, 2}) == 7
    assert PinPatterns.map_key_tuple_field_pin(%{2 => 8}, {1, 2}) == -1
  end
end
