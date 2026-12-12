ExUnit.start()

defmodule ReprRecursiveTest do
  use ExUnit.Case
  alias Patina.ReprRecursive

  test "direct recursive constructors support construction and matching" do
    assert 3 == ReprRecursive.sum(ReprRecursive.list())

    assert {ReprRecursive.List.Cons, 1, {ReprRecursive.List.Cons, 2, ReprRecursive.List.Nil}} ==
             ReprRecursive.list()

    assert 7 == ReprRecursive.tree_sum(ReprRecursive.tree())
    assert {ReprRecursive.Tree.Branch, 3, 4} == ReprRecursive.tree()
  end

  test "self-recursive inferred newtypes fall back to tagged tuples" do
    chain = ReprRecursive.chain()
    assert 2 == ReprRecursive.depth(chain)

    assert {ReprRecursive.Chain.Next, {ReprRecursive.Chain.Next, ReprRecursive.Chain.End}} ==
             chain
  end

  test "mutually recursive enums fall back to tagged tuples" do
    left = ReprRecursive.mutual()
    assert 2 == ReprRecursive.mutual_depth(left)

    assert {ReprRecursive.Left.Next, {ReprRecursive.Right.Next, ReprRecursive.Left.End}} ==
             left
  end

  test "reversed declaration order preserves mutually recursive fallbacks" do
    assert {ReprRecursive.RightFirst.Next,
            {ReprRecursive.LeftLater.Next, ReprRecursive.RightFirst.End}} ==
             ReprRecursive.reverse_mutual()
  end

  test "mutually recursive structs and enums fall back to tagged tuples" do
    outer = ReprRecursive.struct_cycle()

    assert {ReprRecursive.Outer,
            {ReprRecursive.Inner.Next, {ReprRecursive.Outer, ReprRecursive.Inner.End}}} ==
             outer

    assert 1 == ReprRecursive.struct_depth(outer)
  end

  test "generic transparency forwarding detects the recursive caller" do
    value = ReprRecursive.generic()
    assert {ReprRecursive.Generic.Next, {ReprRecursive.Generic.Value, 9}} == value
    assert 9 == ReprRecursive.generic_value(value)
  end

  test "growing generic arguments retain the recursive fallback representation" do
    growing = ReprRecursive.growing()
    assert {ReprRecursive.Growing.Next, {ReprRecursive.Growing.Value, [2]}} == growing
    assert [2] == ReprRecursive.growing_field(growing)
  end

  test "tuple payloads break transparent recursion" do
    tuple = ReprRecursive.tuple_boundary()
    assert {5, ReprRecursive.TupleChain.End} == tuple
    assert 5 == ReprRecursive.tuple_value(tuple)
    assert {6, ReprRecursive.WrappedTuple.End} == ReprRecursive.wrapped_tuple()
  end

  test "list, map, and function payloads break transparent recursion" do
    assert [[]] == ReprRecursive.list_boundary()
    assert %{child: %{}} == ReprRecursive.map_boundary()
    assert is_function(ReprRecursive.function_boundary(), 0)
    assert is_function(ReprRecursive.call_boundary(ReprRecursive.function_boundary()), 0)
  end

  test "explicit tagged and native-record representations break transparent recursion" do
    assert {:wrapped, ReprRecursive.FixedGeneric.End} == ReprRecursive.fixed_generic()

    assert ReprRecursive.NativeWrapper ==
             :records.get_module(ReprRecursive.fixed_record_generic())

    tagged = ReprRecursive.tagged()
    assert {:next, ReprRecursive.TaggedChain.End} == tagged
    assert 1 == ReprRecursive.tagged_depth(tagged)
    record = ReprRecursive.record()
    assert ReprRecursive.RecordChain == :records.get_module(record)
    assert 1 == ReprRecursive.record_depth(record)
  end

  test "variant representations override an enum's transparent attribute" do
    overridden = ReprRecursive.overridden()
    assert ReprRecursive.OverriddenChain == :records.get_module(overridden)
    assert 1 == ReprRecursive.overridden_depth(overridden)
  end
end
