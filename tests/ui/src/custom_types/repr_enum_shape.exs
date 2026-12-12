ExUnit.start()

defmodule ReprEnumShapeTest do
  use ExUnit.Case

  alias Patina.ReprEnumShape
  alias Patina.ReprEnumShape.{AllRecords, RecordFallback, Records}

  test "per-kind keys leave the other kinds at their defaults" do
    assert {:unit, {:value, 1}, {:pair, 2, 3}} == ReprEnumShape.mostly_tagged()
  end

  test "all applies to every kind of variant" do
    {unit, value} = ReprEnumShape.all_records()
    assert AllRecords == :records.get_module(unit)
    assert :Unit == :records.get_name(unit)
    assert [] == :records.get_field_names(unit)
    assert :Value == :records.get_name(value)
  end

  test "unit variants can be tagged" do
    assert {{:first}, {:second}} == ReprEnumShape.tagged_units()
  end

  test "newtypes and other variants can be native records" do
    {value, pair} = ReprEnumShape.records()
    assert Records == :records.get_module(value)
    assert :Value == :records.get_name(value)
    assert 1 == :records.get(:"0", value)
    assert :Pair == :records.get_name(pair)
    assert [:"0", :"1"] == :records.get_field_names(pair)
  end

  test "transparent newtypes can fall back to native records" do
    {first, second, text} = ReprEnumShape.record_fallback()
    assert 1 == first
    assert RecordFallback == :records.get_module(second)
    assert :Second == :records.get_name(second)
    assert "text" == text
    assert 2 == ReprEnumShape.record_fallback_value(second)
    assert -1 == ReprEnumShape.record_fallback_value("text")
  end

  test "transparent newtypes can fall back to tagged tuples" do
    assert {1, {:second, 2}} == ReprEnumShape.tagged_fallback()
  end

  test "newtypes can always be tagged" do
    assert {:value, 1} == ReprEnumShape.always_tagged()
  end

  test "tag_style alone applies to default unit variants" do
    assert {:first_thing, :second_thing} == ReprEnumShape.styled()
  end
end
