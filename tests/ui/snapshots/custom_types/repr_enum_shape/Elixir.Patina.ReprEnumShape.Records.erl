-file("tests/ui/src/custom_types/repr_enum_shape.pt",
      10).

-module('Elixir.Patina.ReprEnumShape.Records').

-compile([no_auto_import]).

-import(erlang, [is_record/3]).

-export_record(['Value', 'Pair']).

-export(['$patina_constructor__Value'/1,
         '$patina_constructor__Pair'/2]).

-record #'Value'{'0'}.

'$patina_constructor__Value'(_0@0_0) ->
    #'Value'{'0' = _0@0_0}.

-record #'Pair'{'0', '1'}.

'$patina_constructor__Pair'(_0@0_0, _1@1_0) ->
    #'Pair'{'0' = _0@0_0, '1' = _1@1_0}.
