ExUnit.start()

defmodule ReprPatinaDefaultTest do
  use ExUnit.Case

  alias Patina.ReprPatinaDefault

  alias Patina.ReprPatinaDefault.{
    DefaultAtom,
    ExplicitAtom,
    Greedy,
    LaterExplicit,
    NarrowFirst,
    Open,
    WideFirst
  }

  test "fieldless structs support atom representation" do
    assert {ReprPatinaDefault.AtomUnit, ReprPatinaDefault.AtomBraced, ReprPatinaDefault.AtomTuple} ==
             ReprPatinaDefault.atom_structs()
  end

  test "fieldless variants are atoms by default" do
    assert {DefaultAtom.Unit, DefaultAtom.Braced, DefaultAtom.Tuple} ==
             ReprPatinaDefault.default_atoms()
  end

  test "fieldless variants support explicit atom representation" do
    assert {ExplicitAtom.Unit, ExplicitAtom.Braced, ExplicitAtom.Tuple} ==
             ReprPatinaDefault.explicit_atoms()
  end

  test "fieldless constructor forms support pattern matching" do
    assert {true, true, true} == ReprPatinaDefault.atom_patterns()
  end

  test "closed newtypes claim transparent shapes from the top" do
    assert 1 = ReprPatinaDefault.greedy_first(1)
    assert "text" = ReprPatinaDefault.greedy_text("text")
    assert :"Elixir.Patina.ReprPatinaDefault.Greedy.Nil" = ReprPatinaDefault.greedy_nil()

    assert {Greedy.Second, 2} = ReprPatinaDefault.greedy_second(2)
  end

  test "declaration order decides which of atom and bool stays transparent" do
    assert {:x, {WideFirst.Flag, true}, true, {NarrowFirst.Name, :x}} ==
             ReprPatinaDefault.source_order()
  end

  test "an open newtype falls back when the enum has other variants" do
    assert {{Open.Open, :value}, "text", Open.Nil, {Open.Pair, 1, 2}} ==
             ReprPatinaDefault.open(:value)

    assert :open == ReprPatinaDefault.classify_open({Open.Open, "text"})
    assert :text == ReprPatinaDefault.classify_open("text")
    assert ReprPatinaDefault.classify_open(Open.Nil) == nil
  end

  test "a later explicit representation reserves its shape before inferred newtypes" do
    assert {LaterExplicit.Inferred, 7} == ReprPatinaDefault.later_inferred(7)
    assert 7 == ReprPatinaDefault.later_explicit(7)
  end

  test "fallback shapes make further newtypes fall back" do
    assert {1, {:number, 2}, {:tuple, {:pair, 3}}, "text"} == ReprPatinaDefault.cascade()

    assert :pair == ReprPatinaDefault.classify_cascade(1)
    assert :tuple == ReprPatinaDefault.classify_cascade({:tuple, {:pair, 3}})
    assert :text == ReprPatinaDefault.classify_cascade("text")
  end

  test "dynamic_wrap wraps a transparent open variant only when needed" do
    assert {7, :none} == ReprPatinaDefault.wrapped(7)
    assert {{:some, :none}, :none} == ReprPatinaDefault.wrapped(:none)
  end

  test "structs use the Patina default too" do
    assert :"Elixir.Patina.ReprPatinaDefault.Unit" = ReprPatinaDefault.unit()
    assert 7 = ReprPatinaDefault.newtype(7)

    assert {ReprPatinaDefault.Record, 7, "seven"} = record = ReprPatinaDefault.record(7, "seven")
    assert 7 = ReprPatinaDefault.record_value(record)
  end
end
