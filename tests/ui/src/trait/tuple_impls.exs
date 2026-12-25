ExUnit.start()

defmodule TupleImplsTest do
  use ExUnit.Case

  alias Patina.TupleImpls

  test "impls on tuples of each arity" do
    assert "()" == TupleImpls.show_unit()
    assert "(i,x,)" == TupleImpls.show_pair(1, "x")
    assert "(i,)(i,x,)(i,x,(i,(),),)" == TupleImpls.show_generic_all(1, "x")
  end

  test "tuple impls share their lexical module with primitive impls" do
    exports = TupleImpls.module_info(:exports)
    assert {:"tuple_impls::Show::show<(_, _)>", 2} in exports
    assert {:"tuple_impls::Show::show<int>", 2} in exports
  end
end
